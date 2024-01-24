From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 24 Jan 2024 17:18:04 +0000
Message-ID: <277116.rc1465295576@nixpkgs.nixlore.dev>
In-Reply-To: <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1465295576
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    # this test also sets setuid permissions on a test file (3oXXX) which doesn't work in a sandbox
> +    "--skip=copy::copy_tests::check_default_mode"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tools to efficiently copy, remove and link large filesets.";
> +    homepage = "https://github.com/wykurz/rcp";
> +    changelog = "https://github.com/wyurz/rcp/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/wykurz/rcp/releases/tag/v${version}";
```
or
```suggestion
    changelog = "https://github.com/wykurz/rcp/releases/tag/${src.rev}";
```
