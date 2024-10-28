From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/generic/setup.sh: lint with ShellCheck
Date: Mon, 28 Oct 2024 13:54:17 +0000
Message-ID: <351849.rc1819101411@nixpkgs.nixlore.dev>
In-Reply-To: <351849.rc1819046638@nixpkgs.nixlore.dev>
References: <351849@nixpkgs.nixlore.dev> <351849.rc1819046638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351849#discussion_r1819101411
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -396,7 +397,7 @@ concatTo() {
>      for arg in "$@"; do
>          IFS="=" read -r name default <<< "$arg"
>          local -n nameref="$name"
> -        if [[ ! -n "${nameref[@]}" && -n "$default" ]]; then
> +        if [[ -z "${nameref[*]-}" && -n "${default-}" ]]; then

I should remove the hyphens:

```bash
        if [[ -z "${nameref[*]}" && -n "$default" ]]; then
```

As the Bash Reference Manual doesn't specify the behavior of `[[ -n "${arr[@]}" ]]`, let's experiment with the command `if [[ -n "${foo[@]}" ]]; then echo yes; else echo no; fi; unset foo`:

| `unset foo` | `foo=""` | `foo=" "` | `foo=" hi"` | `foo="hello hi"` |
|-|-|-|-|-|
| no | no | yes | yes | yes |

|`foo=()`|`foo=("")`|`foo=("" "")` | `foo=("" hi)` | `foo=("hello" "hi")` |
|-|-|-|-|-|
| no | no | yes | yes | yes |

According to the Bash Reference Manual,

> Any element of an array may be referenced using ${name[subscript]}. ... If the word is double-quoted, ${name[*]} expands to a single word with the value of each array member separated by the first character of the IFS variable

This means the following conversion when the first character of the IFS variable is `" "`:

|`foo=()`|`foo=("")`|`foo=("" "")` | `foo=("" hi)` | `foo=("hello" "hi")` |
|-|-|-|-|-|
| `""` | `""` | `" "` | `" hi"` | `"hello hi"` |

It should be safe to say that `[[ -n "${foo[@]}" ]]` behaves like `[[ -n "$foo[*]" ]]`, but only the latter is specified in the Bash Reference Manual.
