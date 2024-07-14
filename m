From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add getFirstOutput
Date: Sun, 14 Jul 2024 13:56:45 +0000
Message-ID: <327114.rc1677140763@nixpkgs.nixlore.dev>
In-Reply-To: <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
References: <327114@nixpkgs.nixlore.dev> <327114.patch.98384afab5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327114#discussion_r1677140763
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1798,6 +1798,43 @@ rec {
> [...]
> +    => "/nix/store/9rz8gxhzf8sw4kf2j2f1grr49w8zx5vj-openssl-1.0.1r-dev"
> +    ```
> +
> +    :::
> +  */
> +  getOutput' = candidates: pkg:
> +    let
> +      output = builtins.head (builtins.filter (name: hasAttr name pkg) candidates ++ [ "out" ]);

`getOutput` only tests for attrset membership, not for `elem output pkg.outputs`; I'm thinking the latter would've made more sense (especially in case of custom names like "include")

Could be more expensive to evaluate though
