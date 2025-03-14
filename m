From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamcontroller: 1.5.0-beta.7 -> 1.5.0-beta.8
Date: Fri, 14 Mar 2025 15:07:42 +0000
Message-ID: <389259.rc1995750304@nixpkgs.nixlore.dev>
In-Reply-To: <389259.patch.eea56c4c0845@nixpkgs.nixlore.dev>
References: <389259@nixpkgs.nixlore.dev> <389259.patch.eea56c4c0845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389259#discussion_r1995750304
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/streamcontroller.nix b/nixos/modules/programs/streamcontroller.nix
> @@ -14,7 +14,10 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages =
> +      [ cfg.package ]

Should we add python interpreter here as well? If yes, how do we make sure we have the same python? Via `passthru`?
