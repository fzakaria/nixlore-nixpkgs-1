From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update: default to nix-update-script
Date: Sat, 12 Apr 2025 15:04:12 +0000
Message-ID: <398131.c2798865746@nixpkgs.nixlore.dev>
In-Reply-To: <398131@nixpkgs.nixlore.dev>
References: <398131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398131#issuecomment-2798865746
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like it’s confusing/unexpected if the update script works but @r-ryantm doesn’t. As in, if `update.nix` correctly uses `nix-update` to update some Rust package but @r-ryantm doesn’t because it’s trying to do a naive thing without updating the Cargo hash and I’d need to set what locally seems like a no‐op explicitly to fix it, I’d find that strange.

Interesting - I find the current situation, where r-ryantm clearly works fine and we still set an updateScript more confusing. But that's mostly from a reviewer perspective, not from a maintainer one.

I guess we can agree that divergence between r-ryantm and local updates in either direction is not good.

Ultimately, I'd like to see updateScript only be set when it's needed to make r-ryantm work. Because that would allow us to analyze every override and see which improvements we would benefit from the most for r-ryantm. Right now, this is not really possible, because of all the noise.
