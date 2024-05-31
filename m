From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: julia.withPackages: git "detected dubious ownership in repository"
Date: Fri, 31 May 2024 04:44:21 +0000
Message-ID: <315890.c2141223456@nixpkgs.nixlore.dev>
In-Reply-To: <315890@nixpkgs.nixlore.dev>
References: <315890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315890#issuecomment-2141223456
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it seems intentional: https://github.com/git/git/commit/f4aa8c8bb11dae6e769cd930565173808cbb69c8

So we have to change the julia builder accordingly, since anything in `/nix/store` is presumably owned by `root`, which is not the user used in the build. Not sure if that'd require an upstream fix, I'm not familiar with julia.
