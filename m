From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Thu, 24 Oct 2024 03:27:42 +0000
Message-ID: <332296.rc1814186054@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc1813144895@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc1813144895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1814186054
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,223 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    services.openthread-border-router.radio.url =
> +      "spinel+hdlc+uart://${cfg.radio.device}?"
> +      + lib.concatStringsSep "&" (
> +        [ "uart-baudrate=${toString cfg.radio.baudRate}" ]
> +        ++ lib.optional cfg.radio.flowControl "uart-flow-control"
> +        ++ lib.optional (cfg.radio.urlQueryString != "") cfg.radio.urlQueryString
> +      );

Oh good catch. Do you know if there's a place to write eval-level tests for nixos modules?
