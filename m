From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ase: fix build
Date: Tue, 01 Jul 2025 17:29:10 +0000
Message-ID: <420916.rc2178174031@nixpkgs.nixlore.dev>
In-Reply-To: <420916.patch.50044f22b7a9@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev> <420916.patch.50044f22b7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916#discussion_r2178174031
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix

Housekeeping (optional but kind): remove `with lib`. You can also enable this on `aarch64-darwin` (tested, or I can pick that up later).

```sh
  meta = {
    description = "Python-based simulations of chemistry framework";
    homepage = "https://github.com/pyscf/pyscf";
    license = lib.licenses.asl20;
    platforms = [
      "x86_64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    maintainers = [ lib.maintainers.sheepforce ];
  };
```
