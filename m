From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Fri, 04 Apr 2025 09:54:22 +0000
Message-ID: <394028.rc2028491208@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2028491208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -128,40 +138,44 @@ in
> [...]
> -        text = builtins.toJSON defaultProfile;
> -      };
> -      "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
> -        text = builtins.toJSON cfg.extraOpts;
> +    environment = {
> +      systemPackages = lib.mkIf (cfg.enable && cfg.package != null) [ cfg.package ];
> +
> +      etc = lib.mkIf cfg.enable {

```suggestion
      # Clean those up and only place the relevant policy files
      etc = lib.mkIf cfg.enable {
```
