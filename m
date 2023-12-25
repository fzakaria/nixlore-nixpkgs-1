From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: 8.1.27, 8.2.14, 8.3.1
Date: Mon, 25 Dec 2023 22:55:53 +0000
Message-ID: <275887.c1869143205@nixpkgs.nixlore.dev>
In-Reply-To: <275887@nixpkgs.nixlore.dev>
References: <275887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275887#issuecomment-1869143205
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is specific to staging-next so it will need to be resolved once this branch is merged into there:

```ShellSession
$ nix log /nix/store/ywz9k07kvjvss97qinj2hbazyagjxyva-php-sqlite3-8.2.14.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/ywz9k07kvjvss97qinj2hbazyagjxyva-php-sqlite3-8.2.14.drv^*'
Running phase: unpackPhase
unpacking source archive /nix/store/fxv63s334wrd08fiawl3nxxcy5fm8jr0-php-8.2.14.tar.bz2
source root is php-8.2.14
setting SOURCE_DATE_EPOCH to timestamp 1703053686 of file php-8.2.14/win32/wsyslog.c
Running phase: patchPhase
applying patch /nix/store/b9gw6qwyxfvljwaagj9w7yg4jzmr0443-sqlite-3.44.0.patch
patching file ext/sqlite3/tests/sqlite3_defensive.phpt
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file ext/sqlite3/tests/sqlite3_defensive.phpt.rej
```
