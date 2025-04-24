From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pkgs/top-level/stage.nix: add pkgsLLVMLibc"
Date: Thu, 24 Apr 2025 14:27:33 +0000
Message-ID: <401317.c2827854531@nixpkgs.nixlore.dev>
In-Reply-To: <401317@nixpkgs.nixlore.dev>
References: <401317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401317#issuecomment-2827854531
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean verify for correctness wrt LLVM – it’s unclear to me why we want to override `libxml2`, `python3`, and `ninja` in the general LLVM bulld. Bootstrapping concerns like that are usually handled in `stdenv` stage overlays, such as in the Darwin `stdenv`. `python3.pkgs.pyyaml` instead of `python3Packages.pyyaml` likely breaks splicing. etc.
