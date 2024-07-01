From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 15:47:24 +0000
Message-ID: <320502.c2200501383@nixpkgs.nixlore.dev>
In-Reply-To: <320502@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#issuecomment-2200501383
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsMusl.spades`, `pkgsStatic.spades` are broken.

> nix build .#pkgsMusl.spades

![image](https://github.com/NixOS/nixpkgs/assets/5861043/1bb33f5d-ef78-4434-aa31-75838a90aa1f)

Logs: https://termbin.com/sik1

As [pkgsMusl.gtest](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtest/default.nix) builds fine. Likely problem is the [non-Nix vendoring](https://github.com/ablab/spades/tree/next/ext/src/googletest/).

A Nix dependency if built independently, will be cached, which de-duplicates builds of this dependency and improve build times for downstream packages. Whenever possible, avoid vendoring and package dependencies as Nix dependencies.
