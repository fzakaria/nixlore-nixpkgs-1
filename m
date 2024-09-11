From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Wed, 11 Sep 2024 17:12:22 +0000
Message-ID: <337953.r2297922685@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#pullrequestreview-2297922685
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Summary of requests:
1. You only need the copy under `pkgs/by-name`. This is a fairly new part of nixpkgs, so many python apps haven't been moved here yet. This is why most of the examples place apps under `python-modules` and is why I didn't catch this in the earlier review.
2. This means you'll need to delete the python module file and undo its addition to python-packages.nix.
3. All of the dependencies need to be listed at the top. This enables nix/nixos to rebuild the package when its dependencies get updated.
4. Since the `matrixzulipbridge` sources don't build an app directly, the `mainProgram` value needs to match the python module name in the `pythonimportscheck`.

(Note: since this is your first contribution, and I'm a teacher by trade, I'm adding all these explanations. Expect future reviews to be more abbreviated and to need a fair bit of research. But you're clearing a major hurdle by adding your first package.)
