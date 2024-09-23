From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Mon, 23 Sep 2024 08:18:23 +0000
Message-ID: <341421.rc1770954551@nixpkgs.nixlore.dev>
In-Reply-To: <341421.rc1770907558@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev> <341421.rc1770907558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#discussion_r1770954551
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_config.sh b/pkgs/servers/sql/postgresql/pg_config.sh
> @@ -0,0 +1,35 @@
> +# The real pg_config needs to be in the same path as the "postgres" binary

@Ma27 No doubt it'd work. If there's no shebang it'll run in the executing shell. I was just curious why it's omitted. 

I usually use writeScriptBin, stick a shebang in the file as
```#! /usr/bin/env bash```
then prepend a shebang in Nix with a specified version (second shebang is effectively ignored then). The reason being editor tooling reading the shebang to know what highlights and checks to apply.

Sorry I've been up all night and was just curious, call it bikeshedding2.0 in hindsight 😸 

Thanks for the replies!
