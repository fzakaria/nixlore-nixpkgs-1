From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: add enable switch
Date: Fri, 25 Oct 2024 12:45:14 +0000
Message-ID: <350233.rc1816618013@nixpkgs.nixlore.dev>
In-Reply-To: <350233.rc1814845352@nixpkgs.nixlore.dev>
References: <350233@nixpkgs.nixlore.dev> <350233.rc1814845352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350233#discussion_r1816618013
X-GitHub-Login: nikstur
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

The primary motivation behind this change is to be able to disable them (e.g. via lib.mkDefault) in a config but then to be able to re-enable all of them at once without having to duplicate the values (e.g. via lib.mkForce for a e.g. a debug build). The assertion wouldn't really achieve that.
