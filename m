From: "benpye" <benpye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tangara-cli: init at 0.4.3
Date: Tue, 24 Dec 2024 04:12:37 +0000
Message-ID: <367227.rc1896358243@nixpkgs.nixlore.dev>
In-Reply-To: <367227.patch.2f50751f439a@nixpkgs.nixlore.dev>
References: <367227@nixpkgs.nixlore.dev> <367227.patch.2f50751f439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367227#discussion_r1896358243
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangara-cli/package.nix b/pkgs/by-name/ta/tangara-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    udev
> +  ];
> +
> +  buildPhase = "cargo --locked build -r -p tangara-cli";
> +  installPhase = ''
> +    mkdir -p $out/bin;
> +    cp -r ./target/release/tangara $out/bin/;
> +  '';

If you use `buildAndTestSubdir` instead of a custom `buildPhase` and `installPhase` you should be able to drop the extra dependencies - from a quick test I think you only need `pkg-config` and `udev`.

```
buildAndTestSubdir = "crates/tangara-cli";
```
