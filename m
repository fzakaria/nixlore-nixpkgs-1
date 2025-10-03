From: "moritz-meier" <moritz-meier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind /nix as read-write
Date: Fri, 03 Oct 2025 13:09:06 +0000
Message-ID: <381032.c3365628821@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032#issuecomment-3365628821
X-GitHub-Login: moritz-meier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem. The Xilinx-Unified installer needs a FHS and the installation is of size ~100GB. Current workaround is to do the installation in the FHS into a directory outside of the nix store like `/build/install_dir` and then leaving the FHS and copying the installation into the nix store e.g. `$out`. The Problem with this is that it takes a lot of time and disk space to do the extra copying and even worst the copying breaks all the absolute symlinks and scripts in the installation.

I dont really get why the nix store must/should be mounted `read-only` in the FHS when it is already mounted as `read-write` in the derivation sandbox?
