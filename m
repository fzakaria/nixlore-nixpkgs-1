From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Wed, 03 Jan 2024 13:22:43 +0000
Message-ID: <278003.rc1440447571@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1440422534@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1440422534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1440447571
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  preConfigure = ''
> +    tar xzf $sqlitesrc
> +    cd sqlite/
> +    ./configure
> +    make sqlite3.c
> +    cp sqlite3.[ch] ../
> +    cd ../
> +  '';

Well, you can pass `sqlite3_src = sqlite.src` to `mkDerivation`, and your phases will have `sqlite3_src` environment variable which will point to the sqlite3 source, either directory or tarball, depending on whether sqlite3 uses `fetchGit` or `fetchTarball`.

This is not vendoring per-se, but still sub-optimal. Since build package knows how to use compiled sqlite3, there should not be need for rebuilding sqlite3 from the source just for the sake of tests.

Upstream README can be misleading. Many people seems to write them like package manages do not exist.
