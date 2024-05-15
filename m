From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdemu: updates, fixes and build simplification
Date: Wed, 15 May 2024 07:30:16 +0000
Message-ID: <311780.rc1601106653@nixpkgs.nixlore.dev>
In-Reply-To: <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
References: <311780@nixpkgs.nixlore.dev> <311780.patch.8a01a18b1ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311780#discussion_r1601106653
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/base.nix b/pkgs/applications/emulators/cdemu/base.nix
> @@ -1,12 +1,16 @@
> -{ pname, version, pkgSha256 }:

I do not think this is how `callPackage` is intended to be used. IMO it is intended to auto-wire (in dependency injection parlance) packages from `pkgs` set (or other scope) and to allow `override`ing the auto-wired arguments.

Mixing it with parameters and attributes configuring the derivation is messy, and, in case of arguments with default value, is prone to future breakage. See also https://github.com/NixOS/nixpkgs/issues/309892

Additionally, calling `callPackage` inside `callPackage` will make it impossible to `override` the dependencies.
