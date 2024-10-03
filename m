From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:36:58 +0000
Message-ID: <346043.rc1786146912@nixpkgs.nixlore.dev>
In-Reply-To: <346043.r2345337917@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.r2345337917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786146912
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/overrides.nix b/pkgs/by-name/ap/apple-sdk/common/overrides.nix
> @@ -0,0 +1,44 @@
> [...]
> +    (lib.mapAttrs (
> +      name: lockinfo:
> +      pkgs.darwin.${name}.overrideAttrs (old: {
> +        inherit (lockinfo) version;
> +        src = apple-oss.${name};
> +      })
> +    ))
> +  ];

Eval perf note, since the SDK is going to be evaluated for every Nixpkgs invocation: Since `filterAttrs` goes through `listToAttrs`, I suspect that replacing this `lib.pipe` with a hand‐coded thing would probably have better perf.

Note that https://github.com/NixOS/nixpkgs/pull/345547 may change this calculus.
