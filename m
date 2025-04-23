From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ovftool: 4.6.2 -> 4.6.3
Date: Wed, 23 Apr 2025 08:16:51 +0000
Message-ID: <401050.c2823450061@nixpkgs.nixlore.dev>
In-Reply-To: <401050@nixpkgs.nixlore.dev>
References: <401050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401050#issuecomment-2823450061
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split on this one, perhaps a more experienced committer could chime in after I merged #378697 to master.

This branch builds fine on x86_64 Linux and Darwin:

- Linux: `NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'with import ./. {}; ovftool.override { acceptBroadcomEula = true; }'`
- Darwin: `NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1 nix-build --system x86_64-darwin -E 'with import ./. {}; ovftool.override { acceptBroadcomEula = true; }'`

This change lets us drop OpenSSL 1, which removes a ton of CVEs. However, this is also sort of (but not really) a breaking change, because VMware got bought by Broadcom, and added a EULA on a patch version. The only thing that's breaking is that now the user needs to say `ovftool.override { acceptBroadcomEula = true; }`. Otherwise, the package is the same but more secure.

I could see either way, because two of the [guidelines for backports](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases) contradict each other in this case:

- ✔️ Security fixes
- ✔️ Minor versions with new functionality, but no breaking changes
