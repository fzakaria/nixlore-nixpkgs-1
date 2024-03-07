From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Thu, 07 Mar 2024 07:58:02 +0000
Message-ID: <292993.rc1515701998@nixpkgs.nixlore.dev>
In-Reply-To: <292993.patch.9ef7195e08f0@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.patch.9ef7195e08f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1515701998
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix

Not sure about this rename. Originally, I wanted to rename the file `packages.nix`, because the term "package" was overloaded a bit in `default.nix`: It was referring to either the extensions available as `pkgs` or `withPackages` - or it was referring to the top-level packages `postgresql_12`, `postgresql_12_jit` etc.

But because every line is changed for the relative path, git doesn't detect it as a rename anymore, so this would just cause conflicts when rebasing.

I did rename the top-level package stuff to `mkAttributes` in `default.nix` later, so maybe I'll just revert the rename here. Packages are pkgs!
