From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: add enable switch
Date: Fri, 25 Oct 2024 13:37:17 +0000
Message-ID: <350233.rc1816706511@nixpkgs.nixlore.dev>
In-Reply-To: <350233.rc1814845352@nixpkgs.nixlore.dev>
References: <350233@nixpkgs.nixlore.dev> <350233.rc1814845352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350233#discussion_r1816706511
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

Okay, makes sense to me. My personal motivation for something like this was to ensure that my system doesn’t depend on any setuid stuff, but that seems like a reasonable use‐case :)
