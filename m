From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Mon, 15 Jul 2024 14:32:02 +0000
Message-ID: <327382.c2228649863@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2228649863
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also works fine:
```nix
boot.kernelPackages = pkgs.linuxPackages_hardened;
services.ananicy = {
  enable = true;
  package = pkgs.ananicy;
};
```
Seems like the issue is with ananicy-cpp.
