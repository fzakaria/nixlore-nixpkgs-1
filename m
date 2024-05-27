From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mov-test-cli, python312Packages.mov-cli-test: init at 1.1.6
Date: Mon, 27 May 2024 07:34:39 +0000
Message-ID: <314898.c2132833737@nixpkgs.nixlore.dev>
In-Reply-To: <314898@nixpkgs.nixlore.dev>
References: <314898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314898#issuecomment-2132833737
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this is solely used as an input to mov-cli, I would suggest not having this as a standalone package and cluttering the packageset for python.

You could adopt the `let... mov-cli-test... in` approach to bundle this as part of the mov-cli package. See how [resholve bundles sedparse](https://github.com/NixOS/nixpkgs/blob/e32580d9d109ddcc4848f1380495e5c668254eda/pkgs/development/misc/resholve/resholve.nix#L18) for reference. 

If in the future we have multiple mov-cli packages that have this as a dependency, it can always be split out into a standalone derivation.
