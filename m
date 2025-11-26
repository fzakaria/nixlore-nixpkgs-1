From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Wed, 26 Nov 2025 18:09:08 +0000
Message-ID: <394028.rc2566024419@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2566024419
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -15,14 +15,85 @@ let
> [...]
> +        text = builtins.toJSON mergedExtraOpts;
> +      };
> +    };
> +  };
> +
> +  mergedExtraOpts = browserPolicies // cfg.extraOpts;
> +  browserPolicies = cfg.policies.${browserType} or { };
> +  selectedBrowserConfig = browserEtcConfig.${browserType} or { };

This is also broken when using `null` as `cfg.package`:

```
error: expected a string but found null: null
at ./nixpkgs/nixos/modules/programs/chromium.nix:76:46:
    75|   browserPolicies = cfg.policies.${browserType} or { };
    76|   selectedBrowserConfig = browserEtcConfig.${browserType} or { };
      |                                              ^
    77| in
```
