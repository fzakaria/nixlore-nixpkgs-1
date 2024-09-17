From: "MaximumWoahverdrive" <MaximumWoahverdrive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel-launcher: init at 7.8.0
Date: Tue, 17 Sep 2024 17:58:16 +0000
Message-ID: <321115.c2356567998@nixpkgs.nixlore.dev>
In-Reply-To: <321115@nixpkgs.nixlore.dev>
References: <321115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321115#issuecomment-2356567998
X-GitHub-Login: MaximumWoahverdrive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be an issue on my end but attempting to launch any ROM errors with:
"Failed to launch emulator. It does not appear to be installed."
this appears to be because it tries to launch run parallel-launcher-lsjs in an incorrect dir.
The following error is logged to stderr:
`sh: line 1: /app/share/parallel-launcher/parallel-launcher-lsjs: No such file or directory`  
parallel-launcher-lsjs is present in the nix store.

This is overlaying `parallel-launcher = final.callPackage ./packages/parallel-launcher/package.nix {};` onto nixpkgs in my system flake.


System info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.10, NixOS, 24.11 (Vicuna), 24.11.20240916.99dc878`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/cjz8w4dgc3rd2n3dqv5c208vygndjyba-source`
