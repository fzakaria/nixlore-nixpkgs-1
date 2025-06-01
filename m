From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/murmur: Get rid of global lib expansion
Date: Sun, 01 Jun 2025 09:12:03 +0000
Message-ID: <412693.rc2118920293@nixpkgs.nixlore.dev>
In-Reply-To: <412693.rc2118878850@nixpkgs.nixlore.dev>
References: <412693@nixpkgs.nixlore.dev> <412693.rc2118878850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412693#discussion_r2118920293
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -5,103 +5,86 @@
> [...]
>      ${cfg.extraConfig}
>    '';
>  in
>  {
> -  imports = [
> -    (mkRenamedOptionModule [ "services" "murmur" "welcome" ] [ "services" "murmur" "welcometext" ])
> -    (mkRemovedOptionModule [ "services" "murmur" "pidfile" ] "Hardcoded to /run/murmur/murmurd.pid now")
> -  ];

See commit message of 3rd commit. I didn't want to open a PR just for that.
