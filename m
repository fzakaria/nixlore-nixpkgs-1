From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: fix executable name
Date: Sun, 28 Jul 2024 01:09:39 +0000
Message-ID: <329929.rc1694039813@nixpkgs.nixlore.dev>
In-Reply-To: <329929.patch.5a8632671667@nixpkgs.nixlore.dev>
References: <329929@nixpkgs.nixlore.dev> <329929.patch.5a8632671667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329929#discussion_r1694039813
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix b/pkgs/by-name/ss/ssm-session-manager-plugin/package.nix
> @@ -60,6 +60,12 @@ buildGoModule rec {
>      fi
>    '';
>  
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 $GOPATH/bin/sessionmanagerplugin-main "$out/bin/session-manager-plugin"

```suggestion
    ln -s sessionmanagerplugin-main $out/bin/session-manager-plugin
```
