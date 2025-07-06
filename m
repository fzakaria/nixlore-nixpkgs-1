From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 01:23:35 +0000
Message-ID: <422798.rc2187879613@nixpkgs.nixlore.dev>
In-Reply-To: <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187879613
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1037,12 +1053,13 @@ fn do_system_switch(action: Action) -> anyhow::Result<()> {
>          die();
>      };
> 
> +    log::debug!("Acquiring lock on file /run/nixos/switch-to-configuration.lock");

Might be worth it to factor `/run/nixos/switch-to-configuration.lock` out to a constant.
