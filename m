From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.5.4 -> 4.9.1
Date: Fri, 08 Dec 2023 05:15:46 +0000
Message-ID: <272774.c1846559465@nixpkgs.nixlore.dev>
In-Reply-To: <272774@nixpkgs.nixlore.dev>
References: <272774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272774#issuecomment-1846559465
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question: should this be backported since the current version (even in `nixos-unstable`) is too old to work?

See this example, particularly `400: Your Sauce Connect version (4.5.4) is no longer supported`:
```
> NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:nixos/nixpkgs/nixos-unstable#sauce-connect -c sc -u cchase2 -k "$KEY"
7 Dec 23:13:16 - Sauce Connect 4.5.4, build 4699 f256a9f 
7 Dec 23:13:16 - REST: Using CA certificate bundle /etc/ssl/certs/ca-bundle.crt.
7 Dec 23:13:16 - REST: Using CA certificate verify path /etc/ssl/certs.
7 Dec 23:13:16 - TUNNEL: Using CA certificate bundle /etc/ssl/certs/ca-bundle.crt.
7 Dec 23:13:16 - TUNNEL: Using CA certificate verify path /etc/ssl/certs.
7 Dec 23:13:16 - ***********************************************************
7 Dec 23:13:16 - Warning: open file limit 1024 is too low!
7 Dec 23:13:16 - Sauce Labs recommends setting it to at least 8000
7 Dec 23:13:16 - ***********************************************************
7 Dec 23:13:16 - Starting up; pid 716459
7 Dec 23:13:16 - Command line arguments: sc -u cchase2 -k **** 
7 Dec 23:13:16 - Log file: /tmp/sc.log
7 Dec 23:13:16 - Pid file: /tmp/sc_client.pid
7 Dec 23:13:16 - Timezone: CST GMT offset: -6h
7 Dec 23:13:16 - Using no proxy for connecting to Sauce Labs REST API.
7 Dec 23:13:17 - Error in checkUpdate: couldn't decode JSON document: json: cannot unmarshal string into Go struct field jsonBuild.Build of type int
7 Dec 23:13:17 - Started scproxy on port 34529.
7 Dec 23:13:17 - Please wait for 'you may start your tests' to start your tests.
7 Dec 23:13:17 - error querying from https://saucelabs.com/rest/v1/cchase2/tunnels, error was: 400: Your Sauce Connect version (4.5.4) is no longer supported (must be newer than 4.5.4). Please download the latest version from https://docs.saucelabs.com/secure-connections/sauce-connect/installation (ref: 87d4d64d). HTTP status: 400 Bad Request
7 Dec 23:13:17 - Sauce Connect could not establish a connection.
7 Dec 23:13:17 - Please check your firewall and proxy settings.
7 Dec 23:13:17 - You can also use the sc --doctor to launch Sauce Connect in diagnostic mode.
7 Dec 23:13:17 - Goodbye.
```
