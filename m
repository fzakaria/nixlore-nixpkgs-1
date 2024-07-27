From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `meta.homepage` endswith a trailling `/`?
Date: Sat, 27 Jul 2024 16:32:52 +0000
Message-ID: <330032.c2254194344@nixpkgs.nixlore.dev>
In-Reply-To: <330032@nixpkgs.nixlore.dev>
References: <330032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330032#issuecomment-2254194344
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a matter of the style only for root paths (e.g. `example.com` and `example.com/` are equivalent).

---

For non-root paths they might point to different pages. Examples found in the Nixpkgs repo:
- https://github.com/NixOS/nixpkgs/blob/3e02ed0e94c3f19b8caf1192d6297e06fccfe8a5/pkgs/applications/audio/brutefir/default.nix#L26
  - [`https://torger.se/anders/brutefir.html`](https://torger.se/anders/brutefir.html) is valid.
  - [`https://torger.se/anders/brutefir.html/`](https://torger.se/anders/brutefir.html/) is not valid.
- https://github.com/NixOS/nixpkgs/blob/3e02ed0e94c3f19b8caf1192d6297e06fccfe8a5/pkgs/tools/package-management/pacman/default.nix#L127
  - [`https://archlinux.org/pacman/`](https://archlinux.org/pacman/) is valid.
  - [`https://archlinux.org/pacman`](https://archlinux.org/pacman) is not valid.

If both are available, I'd suggest to use a canonical one or the one that responds with 200 OK rather than 301 Moved Permanently.
