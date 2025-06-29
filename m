From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sun, 29 Jun 2025 13:53:13 +0000
Message-ID: <419604.c3016720790@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3016720790
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thdxr `bun install --filter=opencode` worked 🎉 — `opencode` can now be built from source!

A few notes about the package declaration, which is a bit more complicated:

-  The Node modules are packaged into a fixed-output derivation (see https://github.com/NixOS/nixpkgs/issues/255890 for context).
-  `opencode-tui` is packaged separately using `buildGoModule`.
-  The final package derivation essentially runs the command found here: https://github.com/sst/opencode/blob/67480e5a1c71a0b65467a724a7b7afa828f93168/packages/opencode/script/publish.ts#L46.
-  I added a patch to `packages/opencode/src/provider/models-macro.ts` that prefetches the JSON list from models.dev during the build instead of fetching it at runtime. This avoids runtime fetch failures in Nix.
