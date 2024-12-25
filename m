From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Wed, 25 Dec 2024 10:48:29 +0000
Message-ID: <355232.rc1897314830@nixpkgs.nixlore.dev>
In-Reply-To: <355232.rc1896619740@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.rc1896619740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1897314830
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      ```nix
> +        bindiff.override { enableIDA = true; }
> +      ```
> +      Note that this would render the entire package unfree and non-redistributable
> +      due to the closed-source, proprietary nature of IDA and its SDK.
> +    '';
> +    homepage = "https://zynamics.com/bindiff.html";
> +    license = with lib.licenses; [ asl20 ];

My reasoning is as follows:
- The unfree package is an SDK, so used at build time.
- It's likely that parts of the SDK end up in the build result for bindiff as code.
- I don't know the license, so I can't tell whether distributing code created with that SDK is allowed.
- Theoretically, when this package is not marked as unfree, then a binary cache could host and redistribute it - even without hosting and redistributing the SDK input. This is the thing to avoid with unfree licenses.
- I'd rather err on the side of caution.

Now this might be more academical than practical. It's possible that the license for IDA allow redistribution of the result. It's very unlikely that this will result in actually being cached, certainly not for upstream / hydra.
