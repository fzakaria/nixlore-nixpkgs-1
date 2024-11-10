From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make nixos-firewall-tool dependency configurable
Date: Sun, 10 Nov 2024 12:01:48 +0000
Message-ID: <345861.c2466706966@nixpkgs.nixlore.dev>
In-Reply-To: <345861@nixpkgs.nixlore.dev>
References: <345861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345861#issuecomment-2466706966
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other option is to replace writeShellApplication with writeShellScriptBin in https://github.com/NixOS/nixpkgs/blob/e9c53bdf9a56b16476a029952caaa264075d3cd8/pkgs/by-name/ni/nixos-firewall-tool/package.nix#L3 to remove the build dependency on shellcheck, and rely on something like https://github.com/NixOS/nixpkgs/pull/353490 instead. It would not remove the dependency, just make it cheaper to build. Also not clear why it would build shellcheck even in a cross-compile scenario. It should come from the nativeBuildInputs.
