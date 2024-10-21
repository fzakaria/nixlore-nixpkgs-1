From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 21 Oct 2024 00:37:02 +0000
Message-ID: <332296.rc1807984318@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1807984318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,216 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +
> +    services.openthread-border-router.radio.url =
> +      "spinel+hdlc+uart://${cfg.radio.device}?"
> +      + lib.concatStringsSep "&" (
> +        (lib.optional (cfg.radio.baudRate != 115200) "uart-baudrate=${toString cfg.radio.baudRate}")
> +        ++ (lib.optional cfg.radio.flowControl "uart-flow-control")
> +        ++ (lib.optional (cfg.radio.extraUrlParams != "") cfg.radio.extraUrlParams)

```suggestion
        "uart-baudrate=${toString cfg.radio.baudRate}"
        ++ lib.optional cfg.radio.flowControl "uart-flow-control"
        ++ lib.optional (cfg.radio.extraUrlParams != "") cfg.radio.extraUrlParams
```
