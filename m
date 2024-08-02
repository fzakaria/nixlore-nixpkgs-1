From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Fri, 02 Aug 2024 23:21:43 +0000
Message-ID: <331862.rc1702393950@nixpkgs.nixlore.dev>
In-Reply-To: <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.patch.fce0006a278d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702393950
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "gk-cli";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/gitkraken/gk-cli/releases/download/v${version}/gk_${version}_Linux_x86_64.zip";
> +    sha256 = "sha256-BZO8MVFxIXXB+9v4yB9XcZ0E68xOIUL7Mot7PZ+5M1U=";

Use of `hash` over `sha256` is preferred as the former provides an easier path to change the hash algorithm in the future
```suggestion
    hash = "sha256-BZO8MVFxIXXB+9v4yB9XcZ0E68xOIUL7Mot7PZ+5M1U=";
```
