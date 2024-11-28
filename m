From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sile:_0.15.6_=E2=86=92_0.15.7?=
Date: Thu, 28 Nov 2024 15:03:13 +0000
Message-ID: <359303.rc1862351565@nixpkgs.nixlore.dev>
In-Reply-To: <359303.rc1861272428@nixpkgs.nixlore.dev>
References: <359303@nixpkgs.nixlore.dev> <359303.rc1861272428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359303#discussion_r1862351565
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -115,6 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
>        ps:
>        with ps;
>        [
> +        # used for module detection, also recommended at runtime for 3rd party module installation
> +        luarocks

> If `luarocks` is only a build dependency, I'd put it in `nativeBuildInputs`. So it won't be propagated.

Yes! That's better indeed.

> As for the wrapping etc, I just noticed that the build doesn't use Nix's wrapping mechanisms, but rather the build itself uses the Lua environment /interpreter that was found during build time to compile documents.

Yes, and a lot of trouble it was to get that working! Vendoring some runtime of our own would have been easy, but then it would be a never ending fiasco because it would never match the host system. Using the host system's Lua sources to embed a VM and keeping the system default module loading paths with us for later use makes it way more versatile to *use* on most systems.

> Not only that, I think I observed correctly that if environment variables `LUA_{,C}PATH` are set to something, the `sile` executable will use them?

Correct.

> If I observed that correctly, these are very good news, and it means that Sile is naturally supporting the declarative environment approach, and that we don't need to reform the expression into a wrapped and unwrapped derivation.

:+1:

> While trying to verify that putting `luarocks` in `nativeBuildInputs` works as expected, I noticed a slightly non-trivial detail there, and I also fixed another minor detail. So my alternative PR is at #359859.

LGTM, I'll close this one.

> Please confirm the above observation, and perhaps we can even slightly modify the attributes in the `passthru` to allow advanced users to use a different Lua environment when using Sile while most importantly, it won't require them to recompile `sile` just due to an additional Lua package.

That would be fantastic.

Also if possible we should probably set the *default* Lua for the derivation to be LuaJIT. We discussed doing that before the Rust makover, but some of the above bits mentioned details were not fully worked out then.

If it can't be the default for some reason I should at least better document upstream how to override the default and use it that way since it is a *huge* speed boost in production.
