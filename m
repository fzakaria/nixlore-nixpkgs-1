From: "yomaq" <yomaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Fri, 24 May 2024 08:13:26 +0000
Message-ID: <314173.rc1613057381@nixpkgs.nixlore.dev>
In-Reply-To: <314173.rc1612994633@nixpkgs.nixlore.dev>
References: <314173@nixpkgs.nixlore.dev> <314173.rc1612994633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1613057381
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -120,11 +132,6 @@ in
>              apply = lib.concatStringsSep ",";
>            };
>  
> -          SECRET_KEY_FILE = mkOption {

Thanks for the quick review!
I made the other changes you pointed out, but as mentioned in the description, when I leave `settings.SECRET_KEY_FILE` option declared and unused (as `SECRET_KEY` is used in `settingsFile` in its place) the healthchecks-manage script complains the variable exists but is undefined, and this appears to break the script entirely.

`settings.SECRET_KEY_FILE` can still be set and work as before because settings is `freeformType = types.attrsOf types.str;` and so still explaining it in the description as before still makes sense I think.
