From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: creates separate vendor directory per hostPlatform
Date: Thu, 17 Apr 2025 19:41:08 +0000
Message-ID: <399518.c2813861827@nixpkgs.nixlore.dev>
In-Reply-To: <399518@nixpkgs.nixlore.dev>
References: <399518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399518#issuecomment-2813861827
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... instead of `buildPackages`(aka. `pkgsBuildHost`) we could force it to use `pkgsBuildBuild`.

Relevant lines:
https://github.com/NixOS/nixpkgs/blob/7d65953df368d20b92cba64f03a70044f28806ae/pkgs/development/compilers/rust/make-rust-platform.nix#L29-L31

Sadly, because cargo is supplied in a non splicing compliant way, the hash becomes different, unfortunately. There may be a quick fix for it, but I don't really want to dig into how the rust bootstrap chain is set up...
