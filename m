From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Tue, 13 Aug 2024 14:59:22 +0000
Message-ID: <318892.rc1715451259@nixpkgs.nixlore.dev>
In-Reply-To: <318892.rc1714618853@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.rc1714618853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1715451259
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
> @@ -81,7 +81,7 @@ in {
>      };
>  
>      client1 = { pkgs, ... }: {
> -      environment.systemPackages = [ pkgs.taskwarrior pkgs.gnutls ];
> +      environment.systemPackages = [ pkgs.taskwarrior2 pkgs.gnutls ];

> Perhaps this `taskserver.nix` should be renamed to `taskserver2.nix` to highlight its purpose of testing version 2 of TaskWarrior?

Hmm I was thinking about it, but that involves a lot of option renames, and upstream still calls this old implementation simply "Taskserver". I did revise though the `taskserver/README.md` to mention Taskwarrior 3 a bit more. I also wrote 2 release-notes lines about this in a separate commit.
