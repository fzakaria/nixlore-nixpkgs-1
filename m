From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd wrapper script breaks clangd for ARM by adding unwanted x86_64 include paths
Date: Thu, 25 Dec 2025 21:27:28 +0000
Message-ID: <348791.c3691757156@nixpkgs.nixlore.dev>
In-Reply-To: <348791@nixpkgs.nixlore.dev>
References: <348791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348791#issuecomment-3691757156
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I figured it out. If you want to have GCC, gcc-arm-embedded, clang and clangd to be installed simultaneously on your system, you need to put the following in your NixOS or home-manager configuration:

```nix
let
  getPrio = pkg: pkg.meta.priority or lib.meta.defaultPriority;
in
home.packages = with pkgs; [
  gcc
  binutils
  gdb
  (lib.setPrio (getPrio gcc + 1) clang)
  (lib.setPrio (getPrio gcc + 1) gcc-arm-embedded)
  (lib.setPrio (getPrio gcc + 2) libclang)
];
```
