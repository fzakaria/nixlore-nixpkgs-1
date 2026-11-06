From: "leonbohn" <leonbohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Fri, 06 Nov 2026 18:34:01 +0000
Message-ID: <419673.c6692431070@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#issuecomment-6692431070
X-GitHub-Login: leonbohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for packaging this.

I have a local derivation for the most recent version 2.16.2 which also includes the Python bindings. It looks very close to this one with the changes being:
- flags `--disable-devel` and `--disable-doxygen` set
- tests disabled via `doCheck = false` as this takes rather long for me

The Python bindings end up in `$out/${python3.sitePackages}` and are picked up correctly, I can `import spot` with the interpreter from nixpks.
What took me a while to figure out is that `python3.withPackages(ps: [ spot ])` build, but it does not pickup the module correctly unless I set `passthru.pythonModule = python3` in the derivation. 

So would you consider adding the passtru and bumping to version 2.16.2 with hash `sha256-UvjQbPm/GuG0MJ7F00Ge9071wZm3HHCiNS5MTwojAqw=`?
