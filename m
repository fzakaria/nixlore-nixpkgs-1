From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to launch
Date: Thu, 04 Jan 2024 11:27:59 +0000
Message-ID: <276755.c1876939673@nixpkgs.nixlore.dev>
In-Reply-To: <276755@nixpkgs.nixlore.dev>
References: <276755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276755#issuecomment-1876939673
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tejing1 Maybe you have an idea? Can we give the dbus-session to the isolated `/tmp` somehow? And for the short term, how can I toggle that boolean in my nixos config?

It's probably doable by a similar mechanism to what we did for `XAUTHORITY`. Add some bash code to `buildFHSEnv` to check if the dbus session bus is in `/tmp`, and if so, bind mount it into the container.

As for the short term, you can set `programs.steam.package = pkgs.steam.override { privateTmp = false; };` to disable it, but that will indeed bring back the problem with steam messing up other electron apps.
