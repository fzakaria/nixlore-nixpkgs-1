From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 14:07:20 +0000
Message-ID: <353131.rc1826575101@nixpkgs.nixlore.dev>
In-Reply-To: <353131.patch.33bb62488717@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev> <353131.patch.33bb62488717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#discussion_r1826575101
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -134,6 +134,7 @@ let
>      "__darwinAllowLocalNetworking"
>      "__impureHostDeps" "__propagatedImpureHostDeps"
>      "sandboxProfile" "propagatedSandboxProfile"
> +    "enabledHardeningOptions"

This is pretty nasty because it removes each `enabledHardeningOptions` set in a call to `stdenv.mkDerivation`.
Any suggestions on how to improve that?
