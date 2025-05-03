From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update build failure: fontconfig/conf.d/10-hm-fonts.conf
Date: Sat, 03 May 2025 22:21:52 +0000
Message-ID: <403907.c2848834719@nixpkgs.nixlore.dev>
In-Reply-To: <403907@nixpkgs.nixlore.dev>
References: <403907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403907#issuecomment-2848834719
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three things:

1. This is not a Nixpkgs issue. There is no `wrapper.nix` file in the Nixpkgs root. Please ask the owner of that file to inherit `teams` instead.

2. `24.11 / unstable` isn't a valid version. Please use either 24.11 or 25.05 (unstable). Mixing Nixpkgs revisions exacerbates issues like these.

3. You're getting this issue because a treewide that implemented the `meta.teams` attribute was merged into `unstable`, and in some packages, this means that `meta.maintainers` no longer exists.
