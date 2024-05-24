From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Fri, 24 May 2024 16:43:32 +0000
Message-ID: <314186.c2129974277@nixpkgs.nixlore.dev>
In-Reply-To: <314186@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#issuecomment-2129974277
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cryolitia is correct, it doesn't seem like `nomacs` is even aware it (transitively) depends on cuda, so manually extending the build inputs isn't the correct solution.

For the time being, I'd suggest we replace `opencv4` in `buildInputs` with `(lib.getOutput "cxxdev" opencv4)`.

Once the python situation improves we can revert this change and let mkDerivation choose dev "by default"
