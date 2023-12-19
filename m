From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Tue, 19 Dec 2023 02:55:13 +0000
Message-ID: <271342.rc1430857307@nixpkgs.nixlore.dev>
In-Reply-To: <271342.r1788015627@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.r1788015627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1430857307
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/monitor-cpu.nix b/pkgs/os-specific/linux/ryzen-smu/monitor-cpu.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitLab }:

I don't think it's a good idea to separate `monitor-cpu` from `ryzen-smu`, there's written in [`README.md`](https://gitlab.com/leogx9r/ryzen_smu/-/blob/master/README.md?ref_type=heads&plain=1#L413) that

> This header file must be compatible with the version of the driver installed.

, and the `monitor-cpu` uses the header file `libsmu.h`.

Separating them may cause version inconsistency, and people may forget to enable ryzen_smu option or even install it on a non-nixos system.

Plus, the name `monitor-cpu` is too common but actually it's for AMD Ryzen processors only.
