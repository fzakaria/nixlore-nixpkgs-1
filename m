From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Tue, 15 Jul 2025 17:42:43 +0000
Message-ID: <424954.rc2208182509@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2208182509
X-GitHub-Login: SuperSandro2000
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

This is probably related to the postfix module.

```
       error: The option `services.postfix.config.recipient_canonical_classes' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/nix/store/qd6rcfggxm1z6lqrj9riz9zd0q500d15-source/hosts/mail': "envelope_recipient, header_recipient"
       - In `/nix/store/p2fs4zm38yji76hk93birlyw97b7ikik-source/nixos/modules/services/mail/postsrsd.nix':
           [
             "envelope_recipient"
             "header_recipient"
           ]
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
