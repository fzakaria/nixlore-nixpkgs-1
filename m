From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie-desktop: Backport fix for Vala 0.56.18
Date: Sun, 09 Mar 2025 00:21:58 +0000
Message-ID: <388241.c2708581704@nixpkgs.nixlore.dev>
In-Reply-To: <388241@nixpkgs.nixlore.dev>
References: <388241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388241#issuecomment-2708581704
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the `vala_0_56_18` commit c931088db16912e1bfe77624a9fc0d96161636f9 here so we can figure out what is going on... But since I think aarch64 ofborg builder is in high load\*\*, to not wait for it maybe can you post the full build log? It would also be nice to

- grep `applying patch` to see whether `46c83b1265b4230668da472d9ef6926941678418.patch` is applied.
- grep `Vala compiler for the host machine: valac` to see the vala version.

Note that `animation.vala:31.2-31.37` is exactly the same line as the upstream issue.

Edit: It builds on ofborg.

---



\*\* *high load: this is likely why `nixosTests.budgie` timeout on aarch64, in an another PR it [took 880s for a `wait_for_window` test to pass](https://github.com/NixOS/nixpkgs/runs/36524262600), they will build fine on hydra.*
