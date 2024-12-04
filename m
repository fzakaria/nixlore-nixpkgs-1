From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Wed, 04 Dec 2024 07:34:05 +0000
Message-ID: <356873.rc1868852959@nixpkgs.nixlore.dev>
In-Reply-To: <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1868852959
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [
> +      gale-username
> +      imurx
> +    ];
> +    platforms = with lib.platforms; darwin ++ linux;

Please fix the Darwin build failure: (or mark as broken)
```
  = note: Undefined symbols for architecture x86_64:
            "_NSAboutPanelOptionApplicationIcon", referenced from:
                muda::platform_impl::platform::MenuItem::fire_menu_item_action::h64e1a2a8a874c4d1 in slimevr-21ea2f26ab760094.muda-d86dd0b6c179dd61.muda.fa38752dc584555d-cgu.00.rcgu.o.rcgu.o
            "_NSAboutPanelOptionApplicationName", referenced from:
                muda::platform_impl::platform::MenuItem::fire_menu_item_action::h64e1a2a8a874c4d1 in slimevr-21ea2f26ab760094.muda-d86dd0b6c179dd61.muda.fa38752dc584555d-cgu.00.rcgu.o.rcgu.o
            "_NSAboutPanelOptionApplicationVersion", referenced from:
                muda::platform_impl::platform::MenuItem::fire_menu_item_action::h64e1a2a8a874c4d1 in slimevr-21ea2f26ab760094.muda-d86dd0b6c179dd61.muda.fa38752dc584555d-cgu.00.rcgu.o.rcgu.o
            "_NSAboutPanelOptionCredits", referenced from:
                muda::platform_impl::platform::MenuItem::fire_menu_item_action::h64e1a2a8a874c4d1 in slimevr-21ea2f26ab760094.muda-d86dd0b6c179dd61.muda.fa38752dc584555d-cgu.00.rcgu.o.rcgu.o
            "_NSAboutPanelOptionVersion", referenced from:
                muda::platform_impl::platform::MenuItem::fire_menu_item_action::h64e1a2a8a874c4d1 in slimevr-21ea2f26ab760094.muda-d86dd0b6c179dd61.muda.fa38752dc584555d-cgu.00.rcgu.o.rcgu.o
          ld: symbol(s) not found for architecture x86_64
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
          
error: could not compile `slimevr` (bin "slimevr") due to 1 previous error
```
