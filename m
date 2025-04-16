From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: add update script; 8.2.100 -> 8.4.0
Date: Wed, 16 Apr 2025 06:45:07 +0000
Message-ID: <398957.rc2046198160@nixpkgs.nixlore.dev>
In-Reply-To: <398957.patch.5338f03232fc@nixpkgs.nixlore.dev>
References: <398957@nixpkgs.nixlore.dev> <398957.patch.5338f03232fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398957#discussion_r2046198160
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
> @@ -227,6 +228,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstallCheck
>    '';
>  
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--url=https://github.com/kovidgoyal/calibre" ];
> +  };

```suggestion
  passthru.updateScript = gitUpdater {
    url = "https://github.com/kovidgoyal/calibre";
    rev-prefix = "v";
  };
```
