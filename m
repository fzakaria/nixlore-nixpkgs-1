From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add riscv64-linux to platforms
Date: Fri, 25 Oct 2024 10:12:37 +0000
Message-ID: <343907.c2437407857@nixpkgs.nixlore.dev>
In-Reply-To: <343907@nixpkgs.nixlore.dev>
References: <343907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343907#issuecomment-2437407857
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! It looks like the upstream patch to fix TinySPARQL is very simple – https://gitlab.gnome.org/GNOME/tinysparql/-/commit/12ed969913cb579f638fa0aa0853aeb6c6c6f536. Perhaps you could add `patches = [ (fetchpatch2 { url = "https://gitlab.gnome.org/GNOME/tinysparql/-/commit/12ed969913cb579f638fa0aa0853aeb6c6c6f536.diff"; … }) ]` to that package, either here in another PR, to fix its build on Musl/RISC‐V so that this works without overlays?
