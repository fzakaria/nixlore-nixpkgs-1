From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: rpcsock perm should reflect provided options
Date: Mon, 01 Jul 2024 10:55:48 +0000
Message-ID: <285299.c2199837885@nixpkgs.nixlore.dev>
In-Reply-To: <285299@nixpkgs.nixlore.dev>
References: <285299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285299#issuecomment-2199837885
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that the current code is not exactly broken because the file will be created by the proper `group` (because this is what the binary is running) and the `chown` will probably just fail to set the proper group later (and it is also set to `execute.nothrow`). Still better to be correct.
