From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/pam: remove pam_cgfs
Date: Tue, 23 Jan 2024 21:03:56 +0000
Message-ID: <283283.c1906914914@nixpkgs.nixlore.dev>
In-Reply-To: <283283@nixpkgs.nixlore.dev>
References: <283283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283283#issuecomment-1906914914
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pam module makes references to cgroups v2 afaict: https://github.com/lxc/lxc/blob/1fbe1b0813ac45a5f80142c55b1bb2aa8ada6c48/src/lxc/pam/pam_cgfs.c

To me it seems like 4 → 5 should have included `-Dpam-cgroup=true`, like the old autotools builds enabled pam with `--enable-pam`, at least I don't see any clear indication this pam module is entirely unnecessary.
