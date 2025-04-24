From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Thu, 24 Apr 2025 14:28:47 +0000
Message-ID: <375330.c2827858295@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2827858295
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t have time to review this for 25.05, but copying initial impressions from https://github.com/NixOS/nixpkgs/pull/401317#issuecomment-2827854531:

> it’s unclear to me why we want to override `libxml2`, `python3`, and `ninja` in the general LLVM bulld. Bootstrapping concerns like that are usually handled in `stdenv` stage overlays, such as in the Darwin `stdenv`. `python3.pkgs.pyyaml` instead of `python3Packages.pyyaml` likely breaks splicing.
