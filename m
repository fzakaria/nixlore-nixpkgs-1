From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esdm: 1.1.1 -> 1.2.0
Date: Fri, 16 Aug 2024 11:18:08 +0000
Message-ID: <335083.rc1719710646@nixpkgs.nixlore.dev>
In-Reply-To: <335083.patch.9c270a7bfad9@nixpkgs.nixlore.dev>
References: <335083@nixpkgs.nixlore.dev> <335083.patch.9c270a7bfad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335083#discussion_r1719710646
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -59,16 +59,17 @@ assert cryptoBackend == "openssl" || cryptoBackend == "botan" || cryptoBackend =
> [...]
> -    hash = "sha256-Z8cIjNI+Qi6O2e72vbEefbCCXyIA+lcEMDzWJReGrUs=";
> +    hash = "sha256-5XctrI02pfCgK1P76AaSkMjiQqav6LX3SMjKr4F44sw=";
>    };
>  
>    nativeBuildInputs = [ meson pkg-config ninja ];
> +
>    buildInputs = [ protobufc ]
>      ++ lib.optional (cryptoBackend == "botan" || botanRng) botan3

```suggestion
  buildInputs =
    lib.optional (cryptoBackend == "botan" || botanRng) botan3
```

I think it can be dropped from regular `buildInputs` when its available from `propagatedBuildInputs` now
