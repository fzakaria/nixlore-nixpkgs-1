From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Mon, 23 Sep 2024 09:56:41 +0000
Message-ID: <336992.c2367743046@nixpkgs.nixlore.dev>
In-Reply-To: <336992@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#issuecomment-2367743046
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you add a package, in the "by-name" directory, you do not need to add it anymore to the "all-packages.nix" file, as it will be imported automatically.

This is the case in this PR. Stuff added in `all-packages.nix` does not follow `pkgs/by-name/<prefix>/<name>/package.nix`.

I did put the binary stuff required by esp-idf in its folder, but this is not imported automatically, since this is not `package.nix`.

This simplify the code, since those packages are mostly generated from `pkgs/by-name/es/esp-idf/source-info.json`, but I'm open to changes there
