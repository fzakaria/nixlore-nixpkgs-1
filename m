From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: init at 2.1.0
Date: Wed, 03 Apr 2024 18:01:37 +0000
Message-ID: <296350.rc1550224306@nixpkgs.nixlore.dev>
In-Reply-To: <296350.rc1550204083@nixpkgs.nixlore.dev>
References: <296350@nixpkgs.nixlore.dev> <296350.rc1550204083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296350#discussion_r1550224306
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

🙇‍♂️ 

`src.rev` was also wrong at changelog URL https://github.com/NixOS/nixpkgs/commit/47f04f4679283ff9a39e49cef1486831134acc18#diff-b9450686bfd6f210e22d3ff3963980f47ed5c01b12c9b74630f55b6698f6bab5R39  

Fixed in https://github.com/NixOS/nixpkgs/commit/fe32ad126745b70553aa86e1e52fea02e1bf45b7
