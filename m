From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Wed, 06 Mar 2024 14:52:17 +0000
Message-ID: <292450.c1981044461@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-1981044461
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried out the unstable version of KDE6 and got the same error as @pbek which prevents launching basically any akonadi based app:

```log
❯ rm -r .local/share/akonadi && akonadictl start --verbose
org.kde.pim.akonadictl: Starting Akonadi Server...
org.kde.pim.akonadictl:    done.
Connecting to deprecated signal QDBusConnectionInterface::serviceOwnerChanged(QString,QString,QString)                                                                                                                                                                                                                                                                                        
org.kde.pim.akonadiserver: Starting up the Akonadi Server...
org.kde.pim.akonadiserver: Found mysql_install_db:  "/run/current-system/sw/bin/mysql_install_db"
org.kde.pim.akonadiserver: Found mysqlcheck:  "/run/current-system/sw/bin/mysqlcheck"
org.kde.pim.akonadiserver: Found mysql_upgrade:  "/run/current-system/sw/bin/mysql_upgrade"
org.kde.pim.akonadiserver: Using mysqld: "/nix/store/1711s696d145rppwg0g395r7cm8zas6m-mariadb-server-10.11.6/bin/mysqld"
org.kde.pim.akonadiserver:  globalConfig :  "/nix/store/kf4sa2ljpz8766m2yvajv42jx4fv5lp1-akonadi-24.02.0/etc/xdg//akonadi/mysql-global.conf"  localConfig :  ""  actualConfig :  "/home/tsandrini/.local/share/akonadi/mysql.conf"
org.kde.pim.akonadiserver: Detected Btrfs, disabling copy-on-write on database files
  ~                                                                                                                                                                                                                                                                                                                                                                                        
❯ org.kde.pim.akonadiserver: mysqld reports version 10.11.6 (MariaDB)
org.kde.pim.akonadiserver: Executing:  "/run/current-system/sw/bin/mysql_install_db" "--defaults-file=/nix/store/kf4sa2ljpz8766m2yvajv42jx4fv5lp1-akonadi-24.02.0/etc/xdg//akonadi/mysql-global.conf --force --basedir=/run/current-system/sw --datadir=/home/tsandrini/.local/share/akonadi/db_data/"
Installing MariaDB/MySQL system tables in '/home/tsandrini/.local/share/akonadi/db_data/' ...
OK

To start mariadbd at boot time you have to copy
support-files/mariadb.service to the right place for your system


Two all-privilege accounts were created.
One is root@localhost, it has no password, but you need to
be system 'root' user to connect. Use, for example, sudo mysql
The second is tsandrini@localhost, it has no password either, but
you need to be the system 'tsandrini' user to connect.
After connecting you can set the password, if you would need to be
able to connect as any of these users with a password and without sudo

See the MariaDB Knowledgebase at https://mariadb.com/kb

You can start the MariaDB daemon with:
cd '/run/current-system/sw' ; /run/current-system/sw/bin/mariadb-safe --datadir='/home/tsandrini/.local/share/akonadi/db_data/'

You can test the MariaDB daemon with mysql-test-run.pl
cd '/run/current-system/sw/OFF' ; perl mariadb-test-run.pl

Please report any problems at https://mariadb.org/jira

The latest information about MariaDB is available at https://mariadb.org/.

Consider joining MariaDB's strong and vibrant community:
https://mariadb.org/get-involved/

org.kde.pim.akonadiserver: Executing: "/nix/store/1711s696d145rppwg0g395r7cm8zas6m-mariadb-server-10.11.6/bin/mysqld" "--defaults-file=/home/tsandrini/.local/share/akonadi/mysql.conf --datadir=/home/tsandrini/.local/share/akonadi/db_data/ --socket=/run/user/1000/akonadi/mysql.socket --pid-file=/run/user/1000/akonadi/mysql.pid"
QSqlDatabase: QMYSQL driver not loaded
QSqlDatabase: available drivers: QSQLITE QMARIADB QMYSQL QODBC QPSQL
org.kde.pim.akonadiserver: Invalid database object during database server startup
org.kde.pim.akonadiserver: terminating connection threads
org.kde.pim.akonadiserver: terminating service threads
org.kde.pim.akonadiserver: stopping db process
org.kde.pim.akonadiserver: Shutting down AkonadiServer...
org.kde.pim.akonadicontrol: Application '/nix/store/kf4sa2ljpz8766m2yvajv42jx4fv5lp1-akonadi-24.02.0/bin/akonadiserver' exited normally...
```

Also tried adding `mariadb` to `environment.systemPackages` but that didn't do anything unfortunately :/
