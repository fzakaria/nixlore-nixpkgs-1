From: "nash-pillai" <nash-pillai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dirbuster: fix usage with wordlists package
Date: Sun, 18 Aug 2024 03:54:12 +0000
Message-ID: <334496.c2295100128@nixpkgs.nixlore.dev>
In-Reply-To: <334496@nixpkgs.nixlore.dev>
References: <334496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334496#issuecomment-2295100128
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkDerivation is converting my absolute symlinks to relative ones, so when the wordlists package copies the wordlists symlink, it no longer points to the right place (because it was relative). To fix this I made dirbuster the symlink that points to wordlists
