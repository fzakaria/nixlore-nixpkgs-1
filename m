From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis: add sequential upgrade path through 8.1
Date: Thu, 06 Aug 2026 05:40:43 +0000
Message-ID: <409138.c5200825709@nixpkgs.nixlore.dev>
In-Reply-To: <409138@nixpkgs.nixlore.dev>
References: <409138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409138#issuecomment-5200825709
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda thanks again for your attention. I have implemented your suggestion! See the updated commits.

However the nixpkgs-vet tool complains that `pkgs/by-name/oc/ocis-bin/` requires a package.nix.  Libressl seems to have a package.nix that aliases `pkgs.libressl` to the latest version. For oCIS however we don't want an `pkgs.ocis-bin` because it's not safe to suddenly upgrade to the latest version (hence this whole rigamarole).

What's the proper way forward here..

Should package.nix permanently alias a specific version? Alias the latest with a warning? Or is there another established by-name pattern for exposing only the explicitly versioned attributes? Should we move the pkg out of pkgs/by_name entirely?
