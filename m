From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basicswap: init at 0.14.3
Date: Thu, 01 Aug 2024 20:45:22 +0000
Message-ID: <297134.rc1700821588@nixpkgs.nixlore.dev>
In-Reply-To: <297134.patch.e49163e2aaad@nixpkgs.nixlore.dev>
References: <297134@nixpkgs.nixlore.dev> <297134.patch.e49163e2aaad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297134#discussion_r1700821588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      repo = "secp256k1";
> +      rev = "anonswap_v0.2";
> +      hash = "sha256-EeUyiYLmgWLQFm0ezLETJrOg3QeLHRx2YVbjwvPMB+Q=";
> +    };
> +  });
> +  coincurve-anonswap = (python3Packages.coincurve.override {
> +    secp256k1 = secp256k1_anonswap;
> +  }).overrideAttrs (old: {

```suggestion
  }).overrideAttrs (old: {
    pname = "coincurve-anonswap";
```

```
coincurve> Executing pypaBuildPhase
coincurve> Creating a wheel...
coincurve> * Getting build dependencies for wheel...
coincurve>
coincurve> ERROR Missing dependencies:
coincurve>      requests
```
