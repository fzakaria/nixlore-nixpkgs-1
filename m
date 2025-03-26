From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmaware: init at 2.4.1
Date: Wed, 26 Mar 2025 02:26:37 +0000
Message-ID: <390431.c2753081208@nixpkgs.nixlore.dev>
In-Reply-To: <390431@nixpkgs.nixlore.dev>
References: <390431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390431#issuecomment-2753081208
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just so you know, there are a few ways to get that hash updated.

1. `nix-update`. In this case, the `nix-update` tool is able to find the new release so `nix run .#nix-update -- vmaware` does the trick (without flakes enabled, `nix-shell -p nix-update --run 'nix-update vmaware'`). This updates the `vmaware` derivation for you.
2. `nix-prefetch-git`. You can get the hash with `nix run .#nix-prefetch-github -- --rev v2.1.1 kernelwernel vmaware`. Then you can plug it into the `vmaware` derivation yourself.
3. You can delete the hash (leave an empty string), build the derivation, and let the Nix error tell you what the hash should be. Most folks likely do this because it is so convenient.
