From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Mon, 26 Aug 2024 19:20:54 +0000
Message-ID: <337288.c2310907603@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2310907603
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don't think it's necessary to change the SDK, we just need a target platform higher than `10.12` to support aligned allocation.

---

Tested compilation on GitHub actions runners for MacOS:

- Before change: [x86_64-darwin](https://github.com/eljamm/nix-rust-debug-info/actions/runs/10565017494/job/29268657322#step:5:394) (fails)
- After change: [x86_64-darwin](https://github.com/eljamm/nix-rust-debug-info/actions/runs/10565070316/job/29268816763) (succeeds)
