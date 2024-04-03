From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Wed, 03 Apr 2024 18:16:40 +0000
Message-ID: <296350.rc1550243144@nixpkgs.nixlore.dev>
In-Reply-To: <296350.rc1550204083@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev> <296350.rc1550204083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#discussion_r1550243144
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.SystemConfiguration
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = komac;
> +    command = "komac --version";
> +    version = src.rev;

From PR checklist

>and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)

I didn't dig the link, that means to run `nix-build --attr pkgs.komac.passthru.tests` 📝
