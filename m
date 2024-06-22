From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papers: 45.0-unstable-2024-03-27 -> 46.2
Date: Sat, 22 Jun 2024 09:58:32 +0000
Message-ID: <320100.rc1649622125@nixpkgs.nixlore.dev>
In-Reply-To: <320100.patch.56fba1e91daa@nixpkgs.nixlore.dev>
References: <320100@nixpkgs.nixlore.dev> <320100.patch.56fba1e91daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320100#discussion_r1649622125
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix

Looks like opening multiple files is [broken when not on `PATH`](https://gitlab.gnome.org/GNOME/Incubator/papers/-/issues/176) (e.g. opening through `nix run` without installing). It would probably be a good idea to add `--prefix PATH : "$out/bin"` to `gappsWrapperArgs` until that is fixed.
