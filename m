From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Mon, 05 Aug 2024 15:23:58 +0000
Message-ID: <332329.c2269337684@nixpkgs.nixlore.dev>
In-Reply-To: <332329@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#issuecomment-2269337684
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - do you happen to know if qtbase with `pkgs.psqlodbc` is fine? It seems to even build on Darwin now. If so, we should do that to fix QT on staging.

Qt's documentation [says](https://doc.qt.io/qt-6/sql-driver.html#how-to-build-the-odbc-plugin-on-unix-and-macos):

> It is recommended that you use unixODBC.

> - for the unixODBC vs iodbc thing I don't think I'm qualified to make a call. What's your opinion on that matter? Or do you know who we should poke on this?

I think the safest thing to do is to continue to provide both, but I think we could probably unify the package expression and have both update at the same time in future?
