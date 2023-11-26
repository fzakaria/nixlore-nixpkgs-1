From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyme: 1.5.2 -> 1.6.0, add version test
Date: Sun, 26 Nov 2023 18:04:34 +0000
Message-ID: <270001.rc1405443775@nixpkgs.nixlore.dev>
In-Reply-To: <270001.patch.cc390604e685@nixpkgs.nixlore.dev>
References: <270001@nixpkgs.nixlore.dev> <270001.patch.cc390604e685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270001#discussion_r1405443775
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
> @@ -40,7 +48,14 @@ rustPlatform.buildRustPackage rec {
>      "--skip=test_run"
>    ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = cyme;

```suggestion
      package = finalAttrs.finalPackage;
```

If you chose to opt for the `finalAttrs` pattern, not a blocker.
