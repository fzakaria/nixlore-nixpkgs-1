From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Sun, 31 Mar 2024 16:21:25 +0000
Message-ID: <300343.rc1545729149@nixpkgs.nixlore.dev>
In-Reply-To: <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.patch.f8b9215e9fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1545729149
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -228,8 +221,8 @@ beamPackages.mixRelease rec {
>    meta = with lib; {
>      description = "ActivityPub microblogging server";
>      homepage = "https://akkoma.social";
> -    license = licenses.agpl3Only;
> -    maintainers = with maintainers; [ mvs ];
> +    license = licenses.agpl3;

Change it back to `agpl3Only`. The `agpl3` variable was removed recently.
The upstream has a copy of [agpl3-or-later](https://akkoma.dev/AkkomaGang/akkoma/src/branch/develop/AGPL-3#L637), but headers of individual files [declare agpl3-only](https://akkoma.dev/AkkomaGang/akkoma/src/branch/develop/AGPL-3#L637). To be on the safe side, we should use `agpl3Only`.
