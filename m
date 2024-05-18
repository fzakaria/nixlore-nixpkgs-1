From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell_generic-builder:_fix_issues_with_GHC=5F?= =?utf-8?q?PACKAGE=5FPATH_in_checkPha=E2=80=A6?=
Date: Sat, 18 May 2024 10:00:00 +0000
Message-ID: <311912.c2118753175@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912#issuecomment-2118753175
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe
```
export GHC_PACKAGE_PATH="$packageConfDir:"
```
is the only time in a normal situation that that variable would be set at the moment since it isn't actually set before `configurePhase`. The idea would thus be to delete the `unset` workaround altogether.

Unfortunately, it is unclear from the git history why this workaround was introduced in the first place, so I've reached out to peti to ask. If I'm right, this is a relic from when this var was set by the GHC setup hook (which has been removed even before generic-builder.nix existed), but I can't be sure yet. That can be complemented by some test builds of course to rule out any obvious problems before we try this.
