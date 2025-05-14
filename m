From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: default withCoreText to true on darwin
Date: Wed, 14 May 2025 19:35:48 +0000
Message-ID: <406734.rc2089610517@nixpkgs.nixlore.dev>
In-Reply-To: <406734.rc2087295983@nixpkgs.nixlore.dev>
References: <406734@nixpkgs.nixlore.dev> <406734.rc2087295983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406734#discussion_r2089610517
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18879,7 +18879,9 @@ self: super: with self; {
>  
>    weasel = callPackage ../development/python-modules/weasel { };
>  
> -  weasyprint = callPackage ../development/python-modules/weasyprint { };
> +  weasyprint = callPackage ../development/python-modules/weasyprint {
> +    harfbuzz = pkgs.harfbuzz.override { withCoreText = stdenv.hostPlatform.isDarwin; };

Actually - I think I see the real problem now:

```
  pango = callPackage ../development/libraries/pango {
    harfbuzz = harfbuzz.override { withCoreText = stdenv.hostPlatform.isDarwin; };
  };
```

pango has the override already. We are consuming both harfbuzz **and** pango in weasyprint. But the harfbuzz used for both is not the same, so we end up with two of them in our dependencies, one `withCoreText` and one without.

That's an indication that we should really just build with this by default.
