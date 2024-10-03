From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:13:13 +0000
Message-ID: <346043.rc1786896706@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786146912@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786146912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786896706
X-GitHub-Login: h7x4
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

I believe #345535 might be a better candidate here. Since the input already is an attrset, you could swap out the pipe piece for `(lib.intersectAttrs pkgs)`.
