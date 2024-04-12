From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Fri, 12 Apr 2024 13:19:41 +0000
Message-ID: <303429.rc1562542470@nixpkgs.nixlore.dev>
In-Reply-To: <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev> <303429.patch.31c9eec06175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#discussion_r1562542470
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -11,86 +9,122 @@ let
> [...]
>  
> -  config = mkIf cfg.enable {
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.settings ? dir);
> +        message = "Use `services.aria2.downloadDir` to set the download directory.";
> +      }

Can we `mkRenamedOptionModule` to remove `downloadDir` and use `settings.dir` instead?
