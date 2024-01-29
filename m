From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Mon, 29 Jan 2024 21:13:16 +0000
Message-ID: <284736.c1915580746@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1915580746
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding qtbase and qtwayland (from Qt5, because searching online it seems that mathematica uses version 5) to my branch again. You could try building it again using the same command above:

```sh
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:rafaelrc7/nixpkgs/mathematica/dbus-lib-fix#mathematica
```

and running with

```sh
./result/bin/mathematica
```

Now, if this doenst work, I really ran out of ideas...
