From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: replace `stdenv.is` in non nix files
Date: Wed, 25 Sep 2024 15:34:03 +0000
Message-ID: <344342.c2374433340@nixpkgs.nixlore.dev>
In-Reply-To: <344342@nixpkgs.nixlore.dev>
References: <344342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344342#issuecomment-2374433340
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we shouldn’t ignore these revisions for blame, as part of the reason to migrate off the old forms is that they’re sometimes incorrect. For instance, `stdenv.hostPlatform.isDarwin` in `nativeBuildInputs` may be wrong. Ignoring the treewide revisions makes it harder to diagnose why it’s being used. I don’t think it should increase the noise of running blames significantly, as unlike reformatting most lines remained untouched.

To put it another way, we should only ignore revisions that are unlikely to be related to answering any questions about the history of why the code is the way it is, because that’s the critical thing `git blame` is useful for when investigating issues.
