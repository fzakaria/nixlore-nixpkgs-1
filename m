From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] perlPackages.SysVirt: 10.9.0 -> 11.0.0
Date: Fri, 14 Feb 2025 19:34:16 +0000
Message-ID: <381827.c2660117727@nixpkgs.nixlore.dev>
In-Reply-To: <381827@nixpkgs.nixlore.dev>
References: <381827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381827#issuecomment-2660117727
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libvirt update itself was already proposed by the bot: https://github.com/NixOS/nixpkgs/pull/375888 , so it would be a good idea to test that one and leave a comment. When that is merged you can rebase the Sys-Virt update; please also adjust the commit title to `perlPackages.SysVirt: 10.9.0 -> 11.0.0` according to the convention then: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions .

> It turns out that, when I do nix develop .#libvirt and then unpackPhase,
I don't get anything fetched into subprojects/keycodemapdb OR
.gitmodules... even though fetchSubmodules = true... So that is very weird
as the following DOES work in order to configure the build:

You accidentally experienced the footgun inherent in fixed-output derivations: you likely fetched without `fetchSubmodules = true` before and forgot to change the hash (I confirmed that your hash is obtained by fetching without submodules, and the one in the bot PR when including submodules).
