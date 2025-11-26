From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Wed, 26 Nov 2025 18:32:48 +0000
Message-ID: <394028.rc2566094256@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2566094256
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -122,47 +193,35 @@ in
> [...]
> -        text = builtins.toJSON defaultProfile;
> -      };
> -      "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
> -        text = builtins.toJSON cfg.extraOpts;
> -      };
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      etc = selectedBrowserConfig;

Why are the policies suddenly only applied for whatever browser is specified in `cfg.package`? This has multiple issues. 

With this as-is, one is no longer able to deploy policies for `chromium` *and* `google-chrome` (*and/or* `brave`). You have to pick *one*.

But this is not the only breaking change here, as this also implies that users who are currently using policies and install their `chromium` or whatever via `environment.systemPackages` (or home-manager or whatever) are suddenly left without their policies configured despite having set `programs.chromium.enable = true`.
