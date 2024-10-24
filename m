From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: add enable switch
Date: Thu, 24 Oct 2024 12:04:26 +0000
Message-ID: <350233.rc1814845352@nixpkgs.nixlore.dev>
In-Reply-To: <350233.patch.7fad2c2e3957@nixpkgs.nixlore.dev>
References: <350233@nixpkgs.nixlore.dev> <350233.patch.7fad2c2e3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350233#discussion_r1814845352
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -227,7 +231,7 @@ in
>    };
>  
>    ###### implementation
> -  config = {
> +  config = lib.mkIf config.security.enableWrappers {

Should we perhaps treat this as an assertion rather than a toggle, failing if any wrappers would otherwise be generated, forcing people to use `lib.mkForce` to express that they definitely don’t need the wrappers that modules have set up for them? I’m okay doing it either way, but I wonder if this might not help track down potential problems and help ensure toggling the option doesn’t silently break the system.
