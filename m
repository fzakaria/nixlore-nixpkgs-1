From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Fri, 13 Jun 2025 11:50:31 +0000
Message-ID: <416090.rc2144931525@nixpkgs.nixlore.dev>
In-Reply-To: <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2144931525
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  passthru = {
> +    # `versionCheckHook` fails due to the program requires `sh` to be available in `PATH`
> +    tests.version = testers.testVersion {
> +      package = s-search;

It's bad practice because the test will not respect any overrides. Instead, use the package after overrides are applied:

```suggestion
      package = finalAttrs.finalPackage;
```
