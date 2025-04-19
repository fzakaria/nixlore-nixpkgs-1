From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualization: add boolean option isVmVariant
Date: Sat, 19 Apr 2025 12:11:25 +0000
Message-ID: <399883.rc2051464160@nixpkgs.nixlore.dev>
In-Reply-To: <399883.patch.4f514098d8c6@nixpkgs.nixlore.dev>
References: <399883@nixpkgs.nixlore.dev> <399883.patch.4f514098d8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399883#discussion_r2051464160
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/build-vm.nix b/nixos/modules/virtualisation/build-vm.nix

Technically it might be better to use `specialArgs` for this, so that whole module imports can be made conditional on this context. We don't have as good of a documentation structure for that though.
The way to do it would be to add `specialArgs.isVmVariant` between lines 14/15, and add it in `eval-config.nix`'s `evalModules` call too.
