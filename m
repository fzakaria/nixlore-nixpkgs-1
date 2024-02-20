From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 20 Feb 2024 17:42:25 +0000
Message-ID: <289701.c1954722691@nixpkgs.nixlore.dev>
In-Reply-To: <289701@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#issuecomment-1954722691
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One very peculiar bug that I've come across is that if I don't add `pkgs.logiops` (v0.3.3) to `environment.systemPackages`, then the systemd service will fail, even if I have `ExecStart = "${pkgs.logiops}/bin/logid"`. However, if I **don't** add `pkgs.logiops_0_2_3` to `environment.systemPackages`, the systemd service seems to run fine (with `ExecStart = "${pkgs.logiops_0_2_3}/bin/logid"`). Is there something that `environment.systemPackages` does that I'm missing, that may cause this issue? Looking at [this implementation](https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/modules/config/system-path.nix) wasn't very enlightening for me.
