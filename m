From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `13bb3040`
Date: Sun, 27 Oct 2024 11:24:19 +0000
Message-ID: <350117.c2439974506@nixpkgs.nixlore.dev>
In-Reply-To: <350117@nixpkgs.nixlore.dev>
References: <350117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350117#issuecomment-2439974506
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at this. `torch-bin` by default is using `python312Packages.triton-bin` for its `triton` dependency, rather than the from-source `python312Packages.triton` (see here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L15803). If you build `python312Packages.triton-bin` you'll see the same error.

I pushed a potential fix here: https://github.com/NixOS/nixpkgs/pull/351627 but I expect it's not correct as-is (see PR comments).
