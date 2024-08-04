From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2-bin: simplify updateScript
Date: Sun, 04 Aug 2024 20:28:48 +0000
Message-ID: <329752.c2267659532@nixpkgs.nixlore.dev>
In-Reply-To: <329752@nixpkgs.nixlore.dev>
References: <329752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329752#issuecomment-2267659532
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that error is due to `platforms = [ "x86_64-darwin" ];` while the r-ryantm bot being x86_64-linux. It's simply unable to build `src` which tries to use darwin bash and tools. The fix is to write a different updateScript much like what i did here: https://github.com/NixOS/nixpkgs/pull/331758/commits/886068298f6a318d8bdcc3707972f5b78c56b589

The trick is that it uses `nix-prefetch-url` rather than building `src`
