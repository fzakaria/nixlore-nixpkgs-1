From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override Python when used with `withPackages` or `buildEnv`
Date: Fri, 13 Sep 2024 05:22:21 +0000
Message-ID: <341482.c2348054396@nixpkgs.nixlore.dev>
In-Reply-To: <341482@nixpkgs.nixlore.dev>
References: <341482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341482#issuecomment-2348054396
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it has to do with these lines:
https://github.com/NixOS/nixpkgs/blob/da4d8527adf8a9924de870429300a48078b3b7ed/pkgs/development/interpreters/python/default.nix#L59

I had to overlay specifically `python311` and not `python3`;
It seems these hardcode the self rather than passing the current self.
