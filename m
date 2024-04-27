From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 27 Apr 2024 01:53:50 +0000
Message-ID: <307068.c2080314100@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2080314100
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR, the generated initrd contains a `libsystemd-shared-256.so` that contains the string `/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-kmod-31-lib/lib/libkmod.so.2`. The cause is probably that systemd uses dlopen instead of dynamic linking for `libkmod.so.2`.

This is an invalid path, so libkmod cannot be loaded, so the initrd fails to load any kernel module.
