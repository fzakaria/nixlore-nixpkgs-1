From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Sun, 06 Apr 2025 12:45:49 +0000
Message-ID: <351678.c2781406096@nixpkgs.nixlore.dev>
In-Reply-To: <351678@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#issuecomment-2781406096
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test (no firewall) fails as below on ofborg:
```
server # [  391.502017] agnos[792]: 2025-04-06T11:22:45.151335Z ERROR acme2::DirectoryBuilder::build{url=https://acme.test/dir custom_http_client=true}: acme2::directory: error=error sending request for url (https://acme.test/dir): error trying to connect: tcp connect error: Connection refused (os error 111)
server # [  391.733060] agnos[792]: Error: error sending request for url (https://acme.test/dir): error trying to connect: tcp connect error: Connection refused (os error 111)
server # [  391.736346] agnos[792]: Caused by:
server # [  391.758209] agnos[792]:     0: error trying to connect: tcp connect error: Connection refused (os error 111)
server # [  391.031303] agnos[827]: 2025-04-06T11:22:45.184952Z  INFO agnos::main_logic: Processing account webmaster@agnos.test
server # [  391.766440] agnos[792]:     1: tcp connect error: Connection refused (os error 111)
server # [  391.780132] agnos[792]:     2: Connection refused (os error 111)
server # [  391.055504] agnos[827]: 2025-04-06T11:22:45.228021Z  INFO agnos::main_logic: Processing account webmaster2@agnos.test
acme # [  392.592332] pebble[660]: Pebble 2025/04/06 11:22:45 GET /nonce-plz -> calling handler()
server # [  392.096253] systemd[1]: agnos.service: Main process exited, code=exited, status=1/FAILURE
server # [  392.134482] systemd[1]: agnos.service: Failed with result 'exit-code'.
server # [  392.177167] systemd[1]: Failed to start agnos.service.
```
See next review comments for non-blocking suggestions.
