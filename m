From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 22:31:49 +0000
Message-ID: <424954.rc2205933783@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2205362393@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2205362393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205933783
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -214,97 +222,114 @@ in
> [...]
> -  config = lib.mkIf cfg.enable {
> -    users.users = lib.optionalAttrs (cfg.user == "postsrsd") {
> -      postsrsd = {
> -        group = cfg.group;
> -        uid = config.ids.uids.postsrsd;
> +  config = lib.mkMerge [
> +    (lib.mkIf (cfg.enable && cfg.configurePostfix && config.services.postfix.enable) {
> +      services.postfix.config = lib.mkIf (cfg.configurePostfix && config.services.postfix.enable) {

Sorry, I'm not very familiar with `lib.mkMerge`. My brain is not seeing how it affects this duplicity (see screenshot):

https://github.com/user-attachments/assets/012b35dd-9c00-410f-881f-f85594f691a2

(not a blocker, just trying to learn)
