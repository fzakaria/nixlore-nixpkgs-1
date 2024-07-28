From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: fix executable name
Date: Sun, 28 Jul 2024 14:17:59 +0000
Message-ID: <329929.rc1694256684@nixpkgs.nixlore.dev>
In-Reply-To: <329929.rc1694039813@nixpkgs.nixlore.dev>
References: <329929@nixpkgs.nixlore.dev> <329929.rc1694039813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329929#discussion_r1694256684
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

I'm not too familiar with go packaging, so I don't know whether there's a proper solution but I'd expect you to be able to use the Makefile somehow, sidestepping all of these issues. The makefile could also be broken for our purposes though. 

If the binary name is entirely wrong, I'd prefer if we just renamed the installed binary. Also please add a comment briefly describing why this workaround needs to exist so that future maintainers who do know how to solve this can easily do it.
