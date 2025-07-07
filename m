From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: populate `arch` and `platform` for more node packages
Date: Mon, 07 Jul 2025 16:25:48 +0000
Message-ID: <422938.rc2190557635@nixpkgs.nixlore.dev>
In-Reply-To: <422938.rc2189992505@nixpkgs.nixlore.dev>
References: <422938@nixpkgs.nixlore.dev> <422938.rc2189992505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422938#discussion_r2190557635
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -70,30 +70,6 @@ let
>        "freebsd"
>      else
>        throw "unsupported os ${platform.uname.system}";
> -  destCPU =

unfortunately, no. destOS/destCPU are fed into nodejs's [`configure.py`](https://github.com/nodejs/node/blob/9c025a9287073ca616060b49c10ff6ca56c2358f/configure.py#L47-L50), as `--dest-os`/`--dest-cpu` respectively. later, [it maps these](https://github.com/nodejs/node/blob/9c025a9287073ca616060b49c10ff6ca56c2358f/unofficial.gni#L92-L103) to `NODE_PLATFORM`/`NODE_ARCH`.

cpu maps 1:1 to arch. but os is slightly more specific than platform. i.e. mac/ios both share the same platform of `darwin`, while being different "os"s.
