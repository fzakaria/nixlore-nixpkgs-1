From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update: default to nix-update-script
Date: Sat, 12 Apr 2025 14:53:22 +0000
Message-ID: <398131.c2798861606@nixpkgs.nixlore.dev>
In-Reply-To: <398131@nixpkgs.nixlore.dev>
References: <398131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398131#issuecomment-2798861606
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like it’s confusing/unexpected if the update script works but @r-ryantm doesn’t. As in, if `update.nix` correctly uses `nix-update` to update some Rust package but @r-ryantm doesn’t because it’s trying to do a naive thing without updating the Cargo hash and I’d need to set what locally seems like a no‐op explicitly to fix it, I’d find that strange.

I don’t mind defaulting to `nix-update-script` across the board though. I guess maybe it would slow @r-ryantm down? But it seems generally superior and maintaining two universal update programs is a bit silly.
