From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Mon, 05 Aug 2024 10:23:45 +0000
Message-ID: <332329.c2268728367@nixpkgs.nixlore.dev>
In-Reply-To: <332329@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#issuecomment-2268728367
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to quick ripgrep for unixODBCDrivers the only consumer seems to be qtbase?
> Any specific program you have in mind?

qtbase is the only thing that links against them directly, but there's also a NixOS module that globally configures unixodbc drivers, and a lot of programs link against unixodbc, presumably expecting to use the globally configured drivers.
