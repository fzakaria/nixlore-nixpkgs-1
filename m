From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.gitlab: loosen the coupling of gitlab services to postgresql and redis
Date: Tue, 06 Feb 2024 18:49:24 +0000
Message-ID: <286532.rc1480397215@nixpkgs.nixlore.dev>
In-Reply-To: <286532.patch.13ba002dd0be@nixpkgs.nixlore.dev>
References: <286532@nixpkgs.nixlore.dev> <286532.patch.13ba002dd0be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286532#discussion_r1480397215
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1276,6 +1276,7 @@ in {
>      systemd.services.gitlab-config = {
>        wantedBy = [ "gitlab.target" ];
>        partOf = [ "gitlab.target" ];
> +      bindsTo = [ "gitlab-db-config.service" ];

This needs to be removed. It makes the test fail even with the fix, since it starts the database initialization when the config runs, which means the backup restoration fails.
