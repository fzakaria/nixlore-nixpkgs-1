From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Tue, 15 Jul 2025 18:16:25 +0000
Message-ID: <424954.rc2208283504@nixpkgs.nixlore.dev>
In-Reply-To: <424954.rc2208182509@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.rc2208182509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2208283504
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -93,66 +230,120 @@ in
> [...]
> +  config = lib.mkMerge [
> +    (lib.mkIf (cfg.enable && cfg.configurePostfix && config.services.postfix.enable) {
> +      services.postfix.config = {
> +        # https://github.com/roehling/postsrsd#configuration
> +        sender_canonical_maps = "socketmap:${cfg.settings.socketmap}:forward";
> +        sender_canonical_classes = "envelope_sender";
> +        recipient_canonical_maps = "socketmap:${cfg.settings.socketmap}:reverse";
> +        recipient_canonical_classes = [

Okay, now both postsrsd and pfix-srsd have the same integration logic. They will only collide like that when both are enabled.
