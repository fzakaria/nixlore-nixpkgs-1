From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: do not use unqualified 'cat' in execStart script
Date: Sun, 01 Dec 2024 19:55:37 +0000
Message-ID: <280720.rc1864998097@nixpkgs.nixlore.dev>
In-Reply-To: <280720.rc1864945415@nixpkgs.nixlore.dev>
References: <280720@nixpkgs.nixlore.dev> <280720.rc1864945415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280720#discussion_r1864998097
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -123,7 +126,7 @@ in {
>          Type = "simple";
>          DynamicUser = true;
>          StateDirectory = name;
> -        ExecStart = "${anki-sync-server-run}/bin/anki-sync-server-run";
> +        ExecStart = anki-sync-server-run;

This is not the package, but this variable: ` anki-sync-server-run = pkgs.writeShellScript "anki-sync-server-run" ''`

I believe the current code is correct?

(that script itself is using getExe in `exec ${lib.getExe cfg.package}` at the end)
