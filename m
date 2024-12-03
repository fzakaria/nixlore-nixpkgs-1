From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Tue, 03 Dec 2024 21:36:50 +0000
Message-ID: <356796.c2515600489@nixpkgs.nixlore.dev>
In-Reply-To: <356796@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#issuecomment-2515600489
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. I had a go at completely refactoring the apparmor nixos tests.
Things done:
- nixfmt on apparmor test
- move apparmor test to `nixos/tests/apparmor` directory
- expected profile contents are now generated in its own file to make the test file less confusing and hard to maintain
- enforce/complain is now being tested via diff of expected against `aa-status`
- path is now tested against `diff`+`file` checking symlink target of `/etc/static/apparmor.d/<name>`
- profile is now checked by `diff` of `/etc/static/apparmor.d/<name>` against original string added in nix config
- test still successfully passes
