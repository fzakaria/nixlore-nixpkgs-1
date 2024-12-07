From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sat, 07 Dec 2024 17:03:49 +0000
Message-ID: <352629.c2525246758@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#issuecomment-2525246758
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated, the major new change is that I now have two separate `hasSystemLibunwind` and `hasStackUnwinding` flags. My assumption is that Darwin and FreeBSD want to use a `libunwind` that comes from "somewhere else" (I assume `stdenv` handles this for those platforms), though I still had to add some exceptions to match the previous behavior. If someone has knowledge of these platforms please weigh on whether these exceptions are actually needed or were just accidental inconsistencies of the previous logic.

If someone is interested in somewhat of a "real world" use-case for this code, here is my example which originally motivated these changes: https://github.com/kuruczgy/lean-esp32/blob/c912a815d079cd5a3d029771c247e692f5516b71/flake.nix

Notably, targeting embedded platforms using nixpkgs is still very rough, so I expect several more changes to be needed, for example support for picolibc or some saner defaults for the hardening flags (currently a lot of them can blow up code size).
