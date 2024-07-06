From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turtle: 0.8 -> 0.9
Date: Sat, 06 Jul 2024 07:02:28 +0000
Message-ID: <324976.c2211686762@nixpkgs.nixlore.dev>
In-Reply-To: <324976@nixpkgs.nixlore.dev>
References: <324976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324976#issuecomment-2211686762
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just put `nautilus` into `symlinkJoin` it has no knowledge of that, the `realpath` of `nautilus` program will still be in the original store path, as will the `libdir` compiled into the program, that is actually used for finding extensions.

You would need to wrap it to set `NAUTILUS_4_EXTENSION_DIR` to find Nautilus extensions like `nautilus-python`, and  `XDG_DATA_DIRS` to find `nautilus-python` scripts.

I have a draft that does the former: https://github.com/NixOS/nixpkgs/pull/319535
