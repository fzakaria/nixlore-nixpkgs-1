From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uuu: fix passthru.updateScript version's regex to proper match the version
Date: Fri, 03 Jan 2025 15:22:28 +0000
Message-ID: <369752.rc1901886162@nixpkgs.nixlore.dev>
In-Reply-To: <369752.patch.307acb885e53@nixpkgs.nixlore.dev>
References: <369752@nixpkgs.nixlore.dev> <369752.patch.307acb885e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369752#discussion_r1901886162
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uuu/package.nix b/pkgs/by-name/uu/uuu/package.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = nix-update-script {
>      extraArgs = [
>        "--version-regex"
> -      "uuu_\\([0-9.]+\\)"
> +      "uuu_\([0-9.]+\)"

Either you want a backslash, in which case `\\(` is correct, or you don't, then write `(` directly.

```
nix-repl> "uuu_\([0-9.]+\)"
"uuu_([0-9.]+)"
```
