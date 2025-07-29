From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Tue, 29 Jul 2025 14:48:35 +0000
Message-ID: <398727.rc2240114507@nixpkgs.nixlore.dev>
In-Reply-To: <398727.rc2173899508@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.rc2173899508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2240114507
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libcxx/default.nix b/pkgs/os-specific/darwin/libcxx/default.nix
> @@ -0,0 +1,26 @@
> +{
> +  apple-sdk,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "libcxx";
> +  inherit (apple-sdk) src version;

`overrideLibcxx` in `pkgs/stdenv/adapters.nix` does, I wonder who we should blame for that? 😆

But since Swift and Qt 5 are the only user (and hopefully Swift won’t be soon? and the Qt 5 one seems dubious to me), that’s hopefully not the end of the world; we can potentially just drop it and the assertion is harmless anyway since 15 > 12.

This is not a blocker for me, but it would be nice for the package name in the store path to be distinguished from an LLVM one, and maybe we can solve both problems at once. Some proposals:

* `libcxx-apple-sdk-15.2`
* `libcxx-0-apple-sdk-15.2` (ensures version comparisons will at least fail harder)

I think that *ideally*, we’d have something like `libcxx-⟨closest upstream LLVM version⟩-apple-sdk-⟨macOS SDK version⟩`. But it might be hard to reliably determine the corresponding LLVM version, given what Apple’s tree is like.
