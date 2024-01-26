From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release.nix: expose `.build` as a direct jobset for hydra
Date: Fri, 26 Jan 2024 20:16:51 +0000
Message-ID: <284090.c1912636595@nixpkgs.nixlore.dev>
In-Reply-To: <284090@nixpkgs.nixlore.dev>
References: <284090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284090#issuecomment-1912636595
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is inconsistent today:

- good: https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs search for "bootstrapTools":
  * You can see jobs like "[bootstrapTools.aarch64-unknown-linux-gnu.build](https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.aarch64-unknown-linux-gnu.build)"
- bad: https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs search for "bootstrapTools":
  * You can see only "[stdenvBootstrapTools.aarch64-unknown-linux-gnu.dist](https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.aarch64-unknown-linux-gnu.dist)" (no `build`)

This PR fixes it.
