From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sat, 08 Jun 2024 19:17:15 +0000
Message-ID: <317900.c2156147434@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2156147434
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I just greatly reduced the PR. Now there's no patching at all; it just loads `darwin.DarwinTools` (seems to be standard to load this; not `darwin` – which is impure) and `xcbuild` directly into `nativeBuildInputs`. Seems to fix the linking errors I saw earlier and is probably much more robust + future proof!

Let me know how this looks.
