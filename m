From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Thu, 09 May 2024 22:30:23 +0000
Message-ID: <307068.c2103550103@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2103550103
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way the scripted initrd patchelfs binaries is incompatible with the way we replace the `.so` references with absolute paths in our systemd derivation. This didn't matter in the past because `libkmod` (needed by `udevadm`) wasn't a dlopen dependency in previous systemd versions.
