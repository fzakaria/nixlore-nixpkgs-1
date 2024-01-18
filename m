From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: clean-up post `stdenvAdapters.useLibsFrom: init`
Date: Thu, 18 Jan 2024 14:33:32 +0000
Message-ID: <281750.rc1457529000@nixpkgs.nixlore.dev>
In-Reply-To: <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
References: <281750@nixpkgs.nixlore.dev> <281750.patch.e515cf0d08a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281750#discussion_r1457529000
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix

In relation to https://github.com/NixOS/nixpkgs/pull/281371: it isn't enough to propagate the `pkgs.stdenv`'s libraries to the adapted stdenv, it's also necessary to take the other stdenv's (e.g. `pkgs.gcc11Stdenv`'s) native platform's tools, e.g. `coreutils`: https://github.com/NixOS/nixpkgs/blob/09f9f1fe1a12bbd7ead80d1390d517e83f0bb5e2/pkgs/build-support/cc-wrapper/default.nix#L90-L91

Currently these aren't exposed in `passthru` or anyhow (except for `env`, which barely can be considered a part of the public interface)
