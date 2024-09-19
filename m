From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protontricks: 1.11.1 -> 1.12.0
Date: Thu, 19 Sep 2024 16:40:23 +0000
Message-ID: <343068.rc1767178108@nixpkgs.nixlore.dev>
In-Reply-To: <343068.rc1767166575@nixpkgs.nixlore.dev>
References: <343068@nixpkgs.nixlore.dev> <343068.rc1767166575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343068#discussion_r1767178108
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
> @@ -35,6 +36,9 @@ buildPythonApplication rec {
>          exec ${lib.getExe steam-run} bash "$@"
>        '';
>      })
> +
> +    # Revert vendored vdf since our vdf includes `appinfo.vdf` v29 support
> +    ./revert-vendored-vdf.patch

Oh yep! Was just thinking there should be a better way to do this and just was about to update it before I saw your comment :sweat_smile:
