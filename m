From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] KiCad: enable caching 3D models on hydra; assorted cleanup
Date: Thu, 22 Feb 2024 05:01:01 +0000
Message-ID: <290338.c1958706168@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338#issuecomment-1958706168
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, the zip compression used for packages3d is not reproducible (it fails nix-build --check)
switching to gzip seems ok and seems to be [endorsed by the recommended practice around stpZ](https://www.mbx-if.org/documents/rec_prac_file_compression_v13.pdf)

unfortunately, this packages rc3 as kicad-unstable, which has already switched to the KICAD8 env vars, so a clean run (which has no previously cached library paths in ~/.config/kicad, ~/.local/share/kicad, or ~/.cache/kicad)
won't be able to discover the libraries
