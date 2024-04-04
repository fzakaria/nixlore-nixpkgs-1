From: "correabuscar" <correabuscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Thu, 04 Apr 2024 10:02:18 +0000
Message-ID: <300055.c2036743143@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2036743143
X-GitHub-Login: correabuscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re [comment](https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2035994897)
@aikooo7  It seems you have found a solution for flakes (I wasn't using the flakes way so I've no idea how that works at the moment)

Regarding `system.replaceRuntimeDependencies`, I've tried it for tests (outside of xz) and it does seem to work for my isolated test case whereby, with some help, I made a rust dynamic lib (.so) which I then use in a rust bin[^1], then used `replaceRuntimeDependencies` to replace the lib[^2] that that bin was using without recompiling the bin during a `# nixos-rebuild switch`.

 disclaimer
Note that I'm very newbie at nix/nixos, I didn't even read the manual or nixpills yet and I'm only using nixos in a VM, so some things may be (obviously) wrongly done in there, use your common sense :) (eg. use 'pname' instead of 'name')

[^1]: the bin and lib are derivations in an overlay like: https://github.com/correabuscar/etcnixos/commit/8d1643504cec9c51832004d96d566b7a1c57ce3e
[^2]: https://github.com/correabuscar/etcnixos/commit/bee1dd58bb31f8c69d1c336670dc5a691e48aed1
