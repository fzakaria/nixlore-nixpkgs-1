From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.{nix_2_28,nix_2_26}: switch simplified meson build
Date: Thu, 27 Mar 2025 22:41:53 +0000
Message-ID: <393509.c2759704883@nixpkgs.nixlore.dev>
In-Reply-To: <393509@nixpkgs.nixlore.dev>
References: <393509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393509#issuecomment-2759704883
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I want to give my feedback -- as someone who runs NixOS and wants to use the released-three-days-ago Nix 2.27.1 -- that I really support a simple and straightforward derivation like this one over the vendored code from the Nix repository. 

Inside the Nix repository, it makes sense! There's lots of value in articulating the build dependency graph between components and enabling minimal rebuild, among other things.

Here in Nixpkgs, I see a lot of value in thinking of Nix primarily as a unitary product... and of thinking of these components (`libnixstore`, etc) as packages in their own right, which happen to be sourced from the same location (`NixOS/nix`).

As I wrote on the Nix Package Manager development Matrix channel, all that code was checked in under `pkgs/tools/package-management/nix/vendor/` uses `2_26` in the path, so 2.27 is the version that figures out how to share it or copy it.

I support merging a version of this just on the grounds that it makes _updating Nix in Nixpkgs_ better.
