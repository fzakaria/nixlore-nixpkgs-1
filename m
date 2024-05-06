From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: rename bin
Date: Mon, 06 May 2024 14:43:50 +0000
Message-ID: <309570.rc1591119852@nixpkgs.nixlore.dev>
In-Reply-To: <309570.patch.35d05033a839@nixpkgs.nixlore.dev>
References: <309570@nixpkgs.nixlore.dev> <309570.patch.35d05033a839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309570#discussion_r1591119852
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spicetify-cli/package.nix b/pkgs/by-name/sp/spicetify-cli/package.nix
> @@ -20,6 +26,7 @@ buildGoModule rec {
>  
>    # used at runtime, but not installed by default
>    postInstall = ''
> +    mv $out/bin/${pname} $out/bin/${meta.mainProgram}

meta.mainProgram should not be used like this. Also it won't work in overlays as you expect it.

```suggestion
    ln -s $out/bin/spicetify-cli $out/bin/spicetify
```
also we should probably use a symlink, to keep the old binary name working.
