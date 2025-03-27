From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 16:16:08 +0000
Message-ID: <392817.rc2017041597@nixpkgs.nixlore.dev>
In-Reply-To: <392817.patch.eb6c20ddb42f@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev> <392817.patch.eb6c20ddb42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#discussion_r2017041597
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bitbox-bridge.nix b/nixos/modules/services/hardware/bitbox-bridge.nix
> @@ -0,0 +1,73 @@
> [...]
> +        type = lib.types.bool;
> +        default = true;
> +        example = false;
> +        description = ''
> +          Run bitbox-bridge.service only when hardware wallet is plugged, also registers the systemd device unit.
> +          This option is enabled by default to save power, when false, bitbox-bridge service runs all the time instead.
> +        '';;
> +      };

I was typing a review comment for this, exactly when you updated :)

So as you can see using `mkEnableOption` auto appends stuff:
```
Whether to enable Run bitbox-bridge.service only.....
```

You want something like this instead:

```suggestion
      runOnMount = lib.mkEnableOption null // {
        default = true;
        description = ''
          Run bitbox-bridge.service only when hardware wallet is plugged, also registers the systemd device unit.
          This option is enabled by default to save power, when false, bitbox-bridge service runs all the time instead.
        '';
      };
```

You can check how it looks by downloading the artifact from our CI NixOS manal build then looking at the options.html.

Or you can build the manual yourself:

```
nix build --print-out-paths ".#htmlDocs.nixosManual.x86_64-linux"
```
