From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Wed, 23 Oct 2024 16:19:11 +0000
Message-ID: <332296.rc1813135739@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1813135739
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,223 @@
> [...]
> +        default = "/dev/ttyUSB0";
> +        description = "The device name of the serial port of the radio device. Ignored if url is manually set.";
> +      };
> +
> +      baudRate = lib.mkOption {
> +        type = lib.types.int;
> +        default = 115200;
> +        description = "The baud rate of the radio device. Ignored if url is manually set.";

```suggestion
        description = "The baud rate of the radio device. Ignored if services.openthread-border-router.radio.url is set.";
```
