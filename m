From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable tests under llvm
Date: Fri, 08 Nov 2024 10:53:27 +0000
Message-ID: <329979.c2464399354@nixpkgs.nixlore.dev>
In-Reply-To: <329979@nixpkgs.nixlore.dev>
References: <329979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329979#issuecomment-2464399354
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're disabling tests I would also mark it as unsupported and document in the adjacent comment it's because the tests are failing. If someone wanted to use nixpkgs to find issues in llvm/clang, hiding the brokenness away makes it harder to identify issues like these and get them fixed. At least if it's unsupported this allows you to get ahold of a build by declaring you're happy with an unsupported build. Not to mention if the tests are broken, users may also encounter brokenness if they tried to use it.
