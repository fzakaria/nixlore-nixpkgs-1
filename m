From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 17:55:04 +0000
Message-ID: <399627.rc2050934645@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050934645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,130 @@
> [...]
> +          rtc = {
> +            portRangeStart = lib.mkOption {
> +              type = lib.types.int;
> +              default = 50000;
> +              description = "Start of UDP port range for WebRTC";
> +            };
> +
> +            portRangeEnd = lib.mkOption {

```suggestion
            port_range_start = lib.mkOption {
              type = lib.types.int;
              default = 50000;
              description = "Start of UDP port range for WebRTC";
            };

            port_range_end = lib.mkOption {
```

The option names now need to match the key in the resulting configuration.
