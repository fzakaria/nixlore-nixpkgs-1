From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fritzing: 1.0.4 -> 1.0.5
Date: Sat, 18 Oct 2025 05:33:27 +0000
Message-ID: <404723.rc2441586799@nixpkgs.nixlore.dev>
In-Reply-To: <404723.patch.8bdb8a5616b1@nixpkgs.nixlore.dev>
References: <404723@nixpkgs.nixlore.dev> <404723.patch.8bdb8a5616b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404723#discussion_r2441586799
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix

```suggestion
    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " (
      [
        "-I${lib.getDev quazip}/include/QuaZip-Qt${lib.versions.major qtbase.version}-${quazip.version}"
        "-I${svgpp}/include"
        "-I${clipper}/include/polyclipping"
      ]
      ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-F${qt5compat}/lib" ]
    );
```
