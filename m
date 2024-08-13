From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Tue, 13 Aug 2024 08:09:15 +0000
Message-ID: <332808.c2285625182@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#issuecomment-2285625182
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://termbin.com/8pkh) is the full build log for `aiosonic` on an `x86_64-linux` NixOS machine, if you want to have a look. It boils down to network (specifically `localhost`, not  `127.0.0.1`) not being available for the builder. This is in issue in `nix`, because `/etc/hosts` is unavailable (see https://github.com/NixOS/nix/issues/1238). 
If you really want those tests, you can substitute `localhost` in the tests with  `127.0.0.1` and the tests pass. 

Here is the diff https://github.com/NixOS/nixpkgs/commit/077bc0ff0ce8c43df89781cbd4783711bd9c07a5
