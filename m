From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sun, 25 Aug 2024 21:49:17 +0000
Message-ID: <335666.c2309006881@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2309006881
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```
>IFS="=" read -r name default <<< "$arg"
>local -n nameref="$name"
>if [[ ! -n "${nameref[@]}" && -n "$default" ]]; then
>            targetref+=( "$default" )
>```
>@tie do you see any problem with that approach?

It treats an array with a single element that is an empty string as empty 😅
Probably not an issue in practice though.
```bash
declare -a arr=( '' )
if [[ -v arr ]]; then
  echo defined
fi
if [[ -z "${arr[@]}" ]]; then
  echo oops
fi
# Output:
# defined
# oops
```
What do you think about the following check?
```bash
# Either variable is not declared,
! type=$(declare -p -- "$name" 2>/dev/null) ||
  # or it is declared but no value is assigned (e.g. empty array),
  [[ -z ${!name+x} ]] ||
  # or it is not an array and is empty.
  [[ ${type#* } != -[aA]* && -z ${!name} ]]
```
That is, we’d treat empty values (empty arrays and strings) consistently by using the default value.

For example,
```bash
set -eu -o pipefail

concatTo() {
    local -n targetref=$1
    shift
    local arg default name type
    for arg; do
        IFS='=' read -r name default <<<"$arg"
        # Append the default value if $name variable is not declared. Note that
        # variable attributes are separate from variable assignment. In addition
        # to that, declare assigns an attribute for name but does not actually
        # create the variable for empty arrays (i.e. `declare -a arr=()`).
        #
        # For compatibility, we treat variables with empty values as undeclared as well.
        if
            # Either variable is not declared,
            ! type=$(declare -p -- "$name" 2>/dev/null) ||
                # or it is declared but no value is assigned (e.g. empty array),
                [[ -z ${!name+x} ]] ||
                # or it is not an array and is empty.
                [[ ${type#* } != -[aA]* && -z ${!name} ]]
        then
            case "$default" in
            '('*)
                # Evaluate array expressions, i.e.
                # `concatTo fooFlags barFlags='(baz)'`.
                #
                # Beware that, just like the regular array assignments, this
                # evaluates Bash code inside the default value. E.g.
                # `declare -a arr='( "$(echo element)" )' && echo "${arr[*]}"` prints
                # `element`.
                local -a defaultArray=$default
                targetref+=("${defaultArray[@]}")
                ;;
            '')
                # Ignores both `undefinedVar=` and `undefinedVar` to avoid
                # appending an empty string for the latter.
                # TODO: perhaps return an error if no default is given and
                # variable is not declared?
                ;;
            *)
                targetref+=("$default")
                ;;
            esac
            continue
        fi

        local -n nameref=$name
        case "${type#* }" in
        -A*)
            echo "concatTo(): ERROR: trying to use concatTo on an associative array." >&2
            return 1
            ;;
        -a*)
            targetref+=("${nameref[@]}")
            ;;
        *)
            if [[ $name == *"Array" ]]; then
                targetref+=("${nameref[@]}")
            else
                # shellcheck disable=SC2206
                targetref+=(${nameref-})
            fi
            ;;
        esac
    done
}


declare -a definedFlags=(b c)
declare -a emptyArray=()
declare emptyString=
declare unboundString
declare string=h
concatTo flagsArray emptyArray=a definedFlags=unused undefinedWithDefaultArray='(d e)' emptyString=f unboundString=g string=unused undefinedWithoutDefault
echo "${flagsArray[@]}"
# Output:
# a b c d e f g h
```
Note that the code above also allows using _arrays_ as default values, e.g.
```bash
concatToVar flagsArray defaultArray='( --foo --bar --baz )'
```
