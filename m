From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 04:33:46 +0000
Message-ID: <368404.c2563304325@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563304325
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also recommend leaving `-fsys` changes to a separate PR. As a comment on the PR it's asking for open ended work that 'looks simple'. I took the bait and looked; it's not simple, it requires more than setting just `-fsys` flags, and then it still breaks.

- `simdutf` is incompatible: 5.0.6 packaged vs 4.0.9 upstream
- `glslang` might work
- `spirv-cross` seems to follow a different naming convention than the one zig expects `lib/libspirv-cross-c.a` vs `lib/libspirv-cross.a`
- `-fsys=<name>` also needs to be accompanied by `--search-prefix ${pkgs.name}`
