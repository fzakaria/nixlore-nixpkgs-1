From: "flohessling" <flohessling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: fix executable name
Date: Sun, 28 Jul 2024 12:45:47 +0000
Message-ID: <329929.rc1694240054@nixpkgs.nixlore.dev>
In-Reply-To: <329929.rc1694039813@nixpkgs.nixlore.dev>
References: <329929@nixpkgs.nixlore.dev> <329929.rc1694039813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329929#discussion_r1694240054
X-GitHub-Login: flohessling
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

I noticed it because the aws cli is not recognizing the plugin as installed anymore. I've then checked the `session-manager-plugin` repository and in that makefile the binary is being build using `go build` with the `-o` parameter to define the binary name as `session-manager-plugin`:

https://github.com/aws/session-manager-plugin/blob/mainline/makefile#L87

If there is no `-o` parameter defined `go build` is using the directory where the `main.go` is located as default name for the binary, which is why the binary is being build as `sessionmanagerplugin-main` with this nixpkg.

I was looking for a possibility to add the `-o` parameter in this package as well but have not found one, which is why I copied how it was when it was still using `buildGoPackage` and have just changed the directory to use the `$GOPATH` variable.

I will add the suggested change and update the PR now!

Thanks a lot! :)
