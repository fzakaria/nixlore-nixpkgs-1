From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 03 Sep 2024 16:23:47 +0000
Message-ID: <335751.rc1742347697@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.f70fb77ea187@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.f70fb77ea187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1742347697
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -33,33 +29,45 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        CoreServices
> +        Security
> +        SystemConfiguration
> +      ]
> +    );
> +
> +  passthru = {
> +    hook = callPackage ./hook.nix { };

I'd leave a comment here linking to the Nixpkgs manual for tauri hook. I really like this use of `passthru` to put the hook in context with the app it's doing the build for.

If `rustPlatform.buildRustPackage` allowed the use of `finalAttrs`, we could do something better here:

```suggestion
    hook = callPackage ./hook.nix { cargo-tauri = finalAttrs.finalPackage; };
```

... which would then allow overlays to re-configure `cargo-tauri`, then have that apply to anything that used the hook.

I think this is just fine, though.
