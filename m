From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Sat, 11 Jan 2025 15:35:33 +0000
Message-ID: <369559.c2585304987@nixpkgs.nixlore.dev>
In-Reply-To: <369559@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#issuecomment-2585304987
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing via Nix is fundamentally incompatible with in-app updates, as either the app will try and fail to update because the store is read-only, or try and succeed and corrupt the store. If it does succeed, a future apply of the NixOS (or nix-darwin or home-manager) config may also rollback the update. TL;DR: if you want in-app updates outside of Nix, do not install via Nix.

---

I should hopefully be able to look at this some more this weekend.
