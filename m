From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix installing gdb scripts
Date: Mon, 03 Jun 2024 18:28:12 +0000
Message-ID: <310856.c2145858182@nixpkgs.nixlore.dev>
In-Reply-To: <310856@nixpkgs.nixlore.dev>
References: <310856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310856#issuecomment-2145858182
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, giving it some more thought, a possible benefit of the original location might be that we could have a single location to whitelist (`/run/current-system/sw/share`). Of course, that requires properly set up `pathsToLink` (might be useful to add that to `environment.enableDebugInfo`), and gdb supporting auto-loading from `XDG_DATA_DIRS`. Not sure if the latter is the case, would need testing.

So maybe we should make it a symlink rather than a move. Assuming there won’t be issues if the file is present twice. But people would probably either whitelist a global location or specific scripts they need anyway.
