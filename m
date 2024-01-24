From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 24 Jan 2024 17:17:56 +0000
Message-ID: <277116.rc1465295444@nixpkgs.nixlore.dev>
In-Reply-To: <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1465295444
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  checkFlags = [
> +    # this test also sets setuid permissions on a test file (3oXXX) which doesn't work in a sandbox
> +    "--skip=copy::copy_tests::check_default_mode"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tools to efficiently copy, remove and link large filesets.";

Descriptions should not end with a period[^1].
```suggestion
    description = "Tools to efficiently copy, remove and link large filesets";
```

[^1]: https://github.com/NixOS/nixpkgs/blob/f863c227fe1d633a615af33861c166d9dca8ad0b/pkgs/README.md#meta-attributes
