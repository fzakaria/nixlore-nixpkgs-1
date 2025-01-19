From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: fix cross build
Date: Sun, 19 Jan 2025 11:47:36 +0000
Message-ID: <375025.rc1921535454@nixpkgs.nixlore.dev>
In-Reply-To: <375025.patch.de1c0f43d48e@nixpkgs.nixlore.dev>
References: <375025@nixpkgs.nixlore.dev> <375025.patch.de1c0f43d48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375025#discussion_r1921535454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -157,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>    nativeBuildInputs =
>      [
> +      perl

Hmm maybe `perl` should be removed from `buildInputs`? I'm building `octave` now locally with this patch, `strictDeps` enabled and with `perl` removed from `buildInputs` and it passed the `configurePhase`...
