From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: make package option nullable
Date: Sun, 11 Aug 2024 23:56:14 +0000
Message-ID: <333685.rc1713083539@nixpkgs.nixlore.dev>
In-Reply-To: <333685.rc1712744605@nixpkgs.nixlore.dev>
References: <333685@nixpkgs.nixlore.dev> <333685.rc1712744605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333685#discussion_r1713083539
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -122,7 +122,7 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = lib.optional (cfg.package != null) cfg.package;

We don't have a `lib.optional` v. `lib.optionals` policy/preference in nixpkgs, both are used with massive frequency, and even semantically I don't see us installing more than one package in this module. Can we drop this comment?
