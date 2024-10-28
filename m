From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Mon, 28 Oct 2024 10:02:13 +0000
Message-ID: <329527.rc1818753471@nixpkgs.nixlore.dev>
In-Reply-To: <329527.rc1815577098@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.rc1815577098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1818753471
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix

An assumption of mine: if people would decide to use OpenFOAM through nixpkgs instead of going for the official debs, it means they are supposed to be at least somewhat familiar with the nixpkgs way of things.

Now a few thoughts:
- Supporting simultaneous multiple versions probably could solved at a higher level, meaning through nix you can mix and match by setting up `$PATH`s to accomodate one own's personal needs.
- It is true that the "official" way of using OpenFOAM is to first go through `source etc/bashrc`, then invoke bash functions/binaries. This contrasts with my initial assumption above, meaning that through documentation we can show how to use it, so that it better integrates in the nixpkgs ecosystem. This covers the development of OpenFOAM extensions as well, as I documented in my PR.
- Elaborating on the wrapper approach, as @SomeoneSerge wrote, it's more flexible because each invocation of a binary is self-contained and not invasive. It means that the case of using one binary from version X and one binary from version Y is totally fine and wouldn't create issues.
