From: "skittishdev" <skittishdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd can't find stdlib headers when run in darwin stdenv
Date: Wed, 03 Sep 2025 17:11:01 +0000
Message-ID: <354768.c3250088124@nixpkgs.nixlore.dev>
In-Reply-To: <354768@nixpkgs.nixlore.dev>
References: <354768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354768#issuecomment-3250088124
X-GitHub-Login: skittishdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @maxbol . What's working for me is having just `clang-tools` in either `packages` or `nativeBuildInputs`, and letting nix figure pull `clang` from elsewhere. I don't have `clang` setup in my Nix-Darwin config, and it's pulling in clang-19.1.7 (unsure where this is coming in from - maybe `stdenv-darwin`?). 

Overall though, this is problematic because now my project reproducibility takes a hit.
