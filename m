From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Tue, 06 Aug 2024 22:15:30 +0000
Message-ID: <318614.rc1706168114@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706168114
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,57 @@ appendToVar() {
> [...]
> +            -A*)
> +                echo "concatStringsSep(): ERROR: trying to use concatStringsSep on an associative array." >&2
> +                return 1 ;;
> +            -a*)
> +                local IFS="$sep"
> +                echo -n "${nameref[*]}" ;;
> +            *)
> +                echo -n "${nameref// /${sep}}" ;;

I think we should be using `printf -v "$varName" …` (assigning output to the variable) and avoid returning the value via stdout to discourage the use of `$(…)` expressions with these functions (so *concatStringsSep****To*** instead of *concatStringsSep*, similar to *concatTo*).

See https://gist.github.com/tie/7e81aaa4b357c486abc197bdbe00f27c#file-tricks-bash-L7-L10 for rationale and examples.

E.g.
```console
$ bash -e -u -o pipefail -O inherit_errexit -c 'echo "$(false)oops"; echo oh no'
oops
oh no
```
