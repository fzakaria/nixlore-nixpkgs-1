From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Fri, 11 Oct 2024 07:15:02 +0000
Message-ID: <347825.rc1796524761@nixpkgs.nixlore.dev>
In-Reply-To: <347825.patch.93af2d0523f4@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.patch.93af2d0523f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1796524761
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -0,0 +1,154 @@
> [...]
> +            default = 3000;
> +          };
> +        };
> +
> +        config = {
> +          serverFiles = "${dataDir}/server-files";
> +          userFiles = "${dataDir}/user-files";
> +          inherit dataDir;

This forces users to use `mkForce` when setting a different data dir. I think we should set it only as a default or expose the option separately if the `serverFiles` and `userFiles` option have to be relative to the data dir.
