From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nf-test: ensure makeWrapper is restricted to nativeBuildInputs
Date: Fri, 13 Sep 2024 10:41:17 +0000
Message-ID: <341532.rc1758635184@nixpkgs.nixlore.dev>
In-Reply-To: <341532.rc1758601565@nixpkgs.nixlore.dev>
References: <341532@nixpkgs.nixlore.dev> <341532.rc1758601565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341532#discussion_r1758635184
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -24,12 +24,6 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      makeWrapper
> -    openjdk17
> -    wget
> -    which
> -    gnused
> -    gawk
> -    coreutils

Sure, I just put this up as a draft to get your opinion, we can proceed (or not) however you want.

This just fixes eval since openjdk doesn't cross-compile and I don't actually use this package myself (it's just a cleanup) so I would like you to check/review that it doesn't break anything for normal use when you're ready.
