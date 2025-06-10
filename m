From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_28: remove
Date: Tue, 10 Jun 2025 07:25:03 +0000
Message-ID: <414681.c2957964986@nixpkgs.nixlore.dev>
In-Reply-To: <414681@nixpkgs.nixlore.dev>
References: <414681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414681#issuecomment-2957964986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Per [pkgs/README.md](pkgs/README.md), these changes should include the addition of an alias in [pkgs/top-level/aliases.nix](pkgs/top-level/aliases.nix).

Yes a line should be added in `aliases.nix`. In this case, it would be just a `throw` statement. I think that it is preferable to fail evaluation rather than silently substituting protobuf 28 for 29.



> Also, is there a reason you don't delete [pkgs/development/libraries/protobuf/28.nix](pkgs/development/libraries/protobuf/28.nix) too?

Definitely.



> Finally, it would be nice to document the reason for removal (in the commit message and this pull request).

I think that removing unused versions of protobuf is a positive thing. The reason we must keep multiple versions around is that some packages are very picky in terms of protobuf version. If there is no reason to keep an old version, it is fair to remove it.
