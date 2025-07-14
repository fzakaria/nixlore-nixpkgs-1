From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 16:23:39 +0000
Message-ID: <424954.rc2205326918@nixpkgs.nixlore.dev>
In-Reply-To: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev> <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#discussion_r2205326918
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,32 +7,57 @@
> [...]
> +  configFile = pkgs.writeText "postsrsd.conf" (renderAttr cfg.settings);
>  in
>  {
>    imports =
> -    map
> +    [
> +      (mkRemovedOptionModule [ "services" "postsrsd" "socketPath" ] ''
> +        Configure/reference `services.postsrsd.settings.socketmap` instead. Note that it has to start with the `inet:` or `unix:` prefix.

nit: this reads to me as a polite reminder about something that was perhaps always the case. I think one additional word makes the fact that the semantics changed clearer (emphasis mine):

> Configure/reference `services.postsrsd.settings.socketmap` instead. Note that it **now** has to start with the `inet:` or `unix:` prefix
