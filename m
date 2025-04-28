From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dformat: init at 0.15.2
Date: Mon, 28 Apr 2025 13:55:42 +0000
Message-ID: <401429.c2835337743@nixpkgs.nixlore.dev>
In-Reply-To: <401429@nixpkgs.nixlore.dev>
References: <401429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401429#issuecomment-2835337743
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@awwpotato I have fixed the `--version` flag and added a `versionCheckHook`. 

When building w/ dub dfmt expects a `bin/dubhash.txt`, which is generated using `git` using git history. `git` is called in `dubhash.d` from dubs `preBuild` phase.

Since there is no git history in the source derivation, I have opted to supply `bin/dubhash.txt` via nix and disabling the prebuild phase in dub by removing it from `dub.json`
