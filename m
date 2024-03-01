From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: restore sqlite default
Date: Fri, 01 Mar 2024 08:24:00 +0000
Message-ID: <292495.c1972730307@nixpkgs.nixlore.dev>
In-Reply-To: <292495@nixpkgs.nixlore.dev>
References: <292495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292495#issuecomment-1972730307
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fighting with #266565 and installing the whole akonadi suite, apparently it wanted to use MariaDB crashing with the following error:

```nix
$ akonadiserver
org.kde.pim.akonadiserver: Akonadi control process not found - aborting.
org.kde.pim.akonadiserver: If you started akonadiserver manually, try 'akonadictl start' instead.
org.kde.pim.akonadiserver: Starting up the Akonadi Server...
QSqlDatabase: QMYSQL driver not loaded
QSqlDatabase: available drivers: QSQLITE QMARIADB QMYSQL QODBC QPSQL
org.kde.pim.akonadiserver: Invalid database object during database server startup
org.kde.pim.akonadiserver: Shutting down AkonadiServer...
``` 

This potentially fixes it?
