From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 15:42:01 +0000
Message-ID: <396271.c2780863545@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780863545
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair. But FDM includes several optional Qt SQL plugins located in $out/opt/freedownloadmanager/plugins/sqldrivers/ after installation. One of these plugins is libqsqlmysql.so, which allows FDM (via Qt's SQL abstraction layer) to potentially connect to MySQL databases if the user configures it. So, this bundled libqsqlmysql.so plugin requires the MySQL client library (libmysqlclient.so) to function at runtime. By adding mysql80 to buildInputs, we make it available in build.
