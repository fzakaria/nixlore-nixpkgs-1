From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Sun, 28 Jul 2024 15:36:34 +0000
Message-ID: <326819.rc1694270970@nixpkgs.nixlore.dev>
In-Reply-To: <326819.patch.a30f794865e7@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev> <326819.patch.a30f794865e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#discussion_r1694270970
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -292,10 +292,20 @@ let
> [...]
> +            enableCET = if self'.stdenv.hostPlatform.isx86_64 then "permissive" else false;
> +            enableCETRuntimeDefault = enableCET != false;
> +          };
> +        } // lib.optionalAttrs (with super'.stdenv.hostPlatform; isx86_64 && isLinux) {
> +          # causes shadowstack disablement
> +          pcre = super'.pcre.override { enableJit = false; };
> +          pcre-cpp = super'.pcre-cpp.override { enableJit = false; };
> +          pcre16 = super'.pcre16.override { enableJit = false; };

These are the first packages that `pkgsExtraHardening` is making an explicit domain‐specific hardening vs. functionality/performance trade‐off for, rather than just blanket‐defaulting a hardening switch on and letting individual packages decide what to do, right?

I’m not opposed necessarily, just want to check that this is something new that’s happening. I do worry a little about bit rot as package options drift without anyone checking `pkgsExtraHardening`. And it might be hard to make judgement calls in future when you’re faced with whether to turn all JITs ever off for security reasons.
