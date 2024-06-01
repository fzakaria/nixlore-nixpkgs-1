From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove the revCount attribute from the generated flake registry
Date: Sat, 01 Jun 2024 09:50:17 +0000
Message-ID: <316225.c2143384947@nixpkgs.nixlore.dev>
In-Reply-To: <316225@nixpkgs.nixlore.dev>
References: <316225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316225#issuecomment-2143384947
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well at least for sourcehut and github, I don't get a `revCount` when I build using a `sourcehut:` or `github:` reference, but I do get one when I build from a local clone:
```
Lix 2.90.0-beta.1
Type :? for help.
nix-repl> :lf sourcehut:~r-vdp/nixos-config
Added 21 variables.

nix-repl> sourceInfo
{
  lastModified = 1717232731;
  lastModifiedDate = "20240601090531";
  narHash = "sha256-zCzXuwkyGoQDRvCSkOi2uv1NMd+yZjufZG6lzGVP5AA=";
  outPath = "/nix/store/9ilkiqfx5m85riwmnc6b0p4qdrwy4s95-source";
  rev = "23b24e1e7d993cb5ec005a3a22345524f9579c39";
  shortRev = "23b24e1";
}

nix-repl> :lf .
Added 23 variables.

nix-repl> sourceInfo
{
  lastModified = 1717232731;
  lastModifiedDate = "20240601090531";
  narHash = "sha256-zCzXuwkyGoQDRvCSkOi2uv1NMd+yZjufZG6lzGVP5AA=";
  outPath = "/nix/store/9ilkiqfx5m85riwmnc6b0p4qdrwy4s95-source";
  rev = "23b24e1e7d993cb5ec005a3a22345524f9579c39";
  revCount = 2319;
  shortRev = "23b24e1";
  submodules = false;
}

nix-repl> :lf github:r-vdp/nixos-config
Added 14 variables.

nix-repl> sourceInfo
{
  lastModified = 1679046474;
  lastModifiedDate = "20230317094754";
  narHash = "sha256-snLGRreRVTsg2pRPpga9Vosi/CZ+NDuNwR+ZbiU3lk4=";
  outPath = "/nix/store/nidlqafv22zwcab53vv1fnlcwpi073rk-source";
  rev = "048496c9d71e6d7e818706830c9b4e40fc786ded";
  shortRev = "048496c";
}
```
