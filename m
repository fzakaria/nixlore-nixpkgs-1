From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri.hook: use finalPackage as cargo-tauri
Date: Wed, 23 Oct 2024 19:52:24 +0000
Message-ID: <350002.rc1813444896@nixpkgs.nixlore.dev>
In-Reply-To: <350002.patch.0bf661a12910@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev> <350002.patch.0bf661a12910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002#discussion_r1813444896
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -12,63 +12,70 @@
> [...]
> -    ];
> -    mainProgram = "cargo-tauri";
> -  };
> -}
> +# We use overrideAttrs, since we can't directly use the finalAttrs pattern with buildRustPackage
> +cargo-tauri.overrideAttrs (
> +  finalAttrs: prevAttrs: {
> +    passthru = {

```suggestion
    passthru = lib.recursiveUpdate prevAttrs.passthru or { } {
```
We should make sure we don't override any previous values set in the future
