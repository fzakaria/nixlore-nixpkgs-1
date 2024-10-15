From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.opentelemetry-proto: fix `protobuf` version
Date: Tue, 15 Oct 2024 11:18:58 +0000
Message-ID: <348738.rc1800974903@nixpkgs.nixlore.dev>
In-Reply-To: <348738.r2369012185@nixpkgs.nixlore.dev>
References: <348738@nixpkgs.nixlore.dev> <348738.r2369012185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348738#discussion_r1800974903
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-proto/default.nix b/pkgs/development/python-modules/opentelemetry-proto/default.nix
> @@ -18,7 +18,7 @@ buildPythonPackage {
>  
>    build-system = [ hatchling ];
>  
> -  dependencies = [ protobuf ];
> +  dependencies = [ protobuf4 ];

Please don't propagate such a versioned package.

> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
