From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.7.0-unstable-2024-05-09 -> 1.9.2
Date: Fri, 21 Jun 2024 06:32:40 +0000
Message-ID: <321055.c2182096777@nixpkgs.nixlore.dev>
In-Reply-To: <321055@nixpkgs.nixlore.dev>
References: <321055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321055#issuecomment-2182096777
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simple and multi both fail. Huh, it's stuck at writing the hardware-configuration.nix file? => This is fixed by adding `modprobe bcachefs` in `createPartitions`/`installer.succeed()`.

But then it failed for me locally at a later stage verifying the nix store. Not sure about that yet.

I have been using the flake from upstream as an overlay on my system for a bit and can still boot at least.
btw, I think you can also delete the patch file, since it's no longer used?
