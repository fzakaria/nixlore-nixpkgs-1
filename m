From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: don't propagate bin output
Date: Sat, 27 Jul 2024 20:35:53 +0000
Message-ID: <328804.c2254248317@nixpkgs.nixlore.dev>
In-Reply-To: <328804@nixpkgs.nixlore.dev>
References: <328804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328804#issuecomment-2254248317
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, I think we should maybe remove the custom `.pc` from `$bin`, and also maybe even delete `wayland-scanner = wayland.bin` from the package set. The `dev` in `nativeBuildInputs` propagating `bin` should now work perfectly fine, so it is with `wayland-scanner.pc`. We'd just write `nativeBuildInputs = [ wayland ]; buildInputs = [ wayland ];` to get both the scanner and the libraries
