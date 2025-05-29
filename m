From: "robotfishe" <robotfishe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: v4l2loopback
Date: Thu, 29 May 2025 20:03:04 +0000
Message-ID: <411759.c2920448663@nixpkgs.nixlore.dev>
In-Reply-To: <411759@nixpkgs.nixlore.dev>
References: <411759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411759#issuecomment-2920448663
X-GitHub-Login: robotfishe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, figured it out. For anyone else who finds their way here, my strategy was to download the current v4l2loopback package from github:

`wget -O 4vl2loopback-module.nix https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/os-specific/linux/v4l2loopback/default.nix`

and then add this to my configuration.nix file to make it pull the module from the local file:

```
  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModulePackages = [ (config.boot.kernelPackages.callPackage ./v4l2loopback.nix {}) ];

```
