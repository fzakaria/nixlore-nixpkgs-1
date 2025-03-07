From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 08:51:34 +0000
Message-ID: <387625.rc1984680520@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984022313@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984022313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984680520
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +    lib.mkIf (cfg.enable) {
> +
> +      assertions = [
> +        {
> +          assertion = lib.trivial.xor (cfg.settings.lapi.credentials != null) (
> +            cfg.settings.lapi.credentialsFile != null
> +          );
> +          message = "Please specify either cfg.settings.lapi.credentials, or cfg.settings.lapi.credentialsFile, not more, not less.";

you're right, my bad
