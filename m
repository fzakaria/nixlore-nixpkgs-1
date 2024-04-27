From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movim: include authentication patch & remove parallel dependency
Date: Sat, 27 Apr 2024 07:17:56 +0000
Message-ID: <307130.rc1581748853@nixpkgs.nixlore.dev>
In-Reply-To: <307130.patch.13852fc9ad82@nixpkgs.nixlore.dev>
References: <307130@nixpkgs.nixlore.dev> <307130.patch.13852fc9ad82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307130#discussion_r1581748853
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
> @@ -94,39 +92,42 @@ php.buildComposerProject (finalAttrs: {
> [...]
> +      file="$1"
> +      tmp="$(mktemp)"
> +      esbuild $file --minify --target=${lib.escapeShellArg minify.script.target} --outfile=$tmp
> +      [[ "$(stat -c %s $tmp)" -lt "$(stat -c %s $file)" ]] && mv $tmp $file
> +    }
> +
> +    find ./public -type f -iname "*.js" | while read -r file; do
> +      script_minify $file &

```suggestion
      script_minify $file
```
