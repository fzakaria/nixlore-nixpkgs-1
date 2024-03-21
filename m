From: "Kasper24" <Kasper24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Thu, 21 Mar 2024 23:59:56 +0000
Message-ID: <293117.c2014069591@nixpkgs.nixlore.dev>
In-Reply-To: <293117@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#issuecomment-2014069591
X-GitHub-Login: Kasper24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into an issue with the systemd service not having pinentry in PATH. Works fine when I run goldwarden daemonize manually though.
```
Error: exec: "pinentry": executable file not found in $PATH
```

Adding this to the systemd service fixed it.
```nix
path = [ config.programs.gnupg.agent.pinentryPackage ];
```
