From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Tue, 01 Jul 2025 13:22:08 +0000
Message-ID: <421352.c3024003473@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#issuecomment-3024003473
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eg, to currently run this, I put these into my nixos-config-pkgs:

```
    (python3.withPackages (ps: [ps.websockets]))
    cava # audio visualizer
    qt6.qtwebsockets
    (callPackage /home/stschiff/projects/nixpkgs/pkgs/by-name/ku/kurve/package.nix {})
```

This would be fine for me to post as installation instructions for now. 

I tried adding these to the derivation: 

```{
  stdenv,
  lib,
  fetchFromGitHub,
  nix-update-script,
  kdePackages,
  qt6,
  python3,
  cava,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "kurve";
  version = "0.4.0";
  dontWrapQtApps = true;

  buildInputs = [
    (python3.withPackages (ps: [ps.websockets]))
    qt6.qtwebsockets
    cava
  ];
```

but as there correctly is no binary, the paths don't get recognized as runtime dependencies by nix and not included in the final closure. 

I would be fine releasing without specifying these in this derivation, apart from the description and the installation instructions in the repo. 

There are many other programs that do similar things, like the mc prisma client which has an (optional) runtime dependency on MCEdit, but doesn't pull it in automatically and requires the user to add it to packages manually. 

(LLM advises to trick nix into including the dependencies by faking an ELF binary, but that seems... unnecessary.)
