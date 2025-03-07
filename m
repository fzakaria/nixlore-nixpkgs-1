From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: add tags to go check
Date: Fri, 07 Mar 2025 14:14:54 +0000
Message-ID: <387742.rc1985129806@nixpkgs.nixlore.dev>
In-Reply-To: <387742.rc1984364759@nixpkgs.nixlore.dev>
References: <387742@nixpkgs.nixlore.dev> <387742.rc1984364759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387742#discussion_r1985129806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -300,8 +300,11 @@ in
>        # We do not set trimpath for tests, in case they reference test assets
>        export GOFLAGS=''${GOFLAGS//-trimpath/}
>  
> +      declare -a flags
> +      flags+=(''${tags:+-tags=$(concatStringsSep "," tags)})

> Is this not already done in buildGoDir itself?

That seems to not have any effect. 

> Is the idea to disable tags for tests specifically?

Nope, they should just be caried over.
