From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Tue, 04 Jun 2024 14:50:51 +0000
Message-ID: <315205.c2147737015@nixpkgs.nixlore.dev>
In-Reply-To: <315205@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#issuecomment-2147737015
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I also think this is the way to approach this.

I would make it somewhat similar to how it's done in the derivation for [`rio`](https://github.com/NixOS/nixpkgs/blob/42dd9b11a64791f15bc0a9316764bf2911fb906a/pkgs/applications/terminal-emulators/rio/default.nix):

1) A separate block of alphabetically sorted inputs with `, withWayland ? true` at the start.
2) Optionally a separate block of `buildInputs` with `lib.optionals withWayland`.
3) A separate derivation in `all-packages.nix` called `tracy-x11` with `withWayland` set to `false`.
