From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 11 Jun 2025 15:39:38 +0000
Message-ID: <412768.c2963316258@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-2963316258
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Folks, let's not hold this PR [hostage](https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns/) to the question of whether `meta.mainProgram` causes rebuilds. It's the place where [we've decided to annotate](https://github.com/NixOS/nixpkgs/issues/219567) what the name of the binary is, and I think it's a fine choice. Because it ~never changes, having a change to it cause rebuilds is only a theoretical concern, and not a very big one even then.

This PR moves the standard incrementally forward from `pname` (the package name) to `meta.mainProgram`. It's a good increment. We should do it.
