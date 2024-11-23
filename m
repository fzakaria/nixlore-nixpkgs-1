From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: 0.0.21 -> 0.0.23
Date: Sat, 23 Nov 2024 10:32:49 +0000
Message-ID: <358324.rc1855167986@nixpkgs.nixlore.dev>
In-Reply-To: <358324.rc1855091405@nixpkgs.nixlore.dev>
References: <358324@nixpkgs.nixlore.dev> <358324.rc1855091405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358324#discussion_r1855167986
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmfakecloud/webui.nix b/pkgs/by-name/rm/rmfakecloud/webui.nix
> @@ -1,37 +1,46 @@
> [...]
> +    nodejs
> +    pnpm_9.configHook
> +  ];
> +
>    meta = with lib; {
>      description = "Only the webui files for rmfakecloud";
>      homepage = "https://ddvk.github.io/rmfakecloud/";
>      license = licenses.agpl3Only;

That'd inherit the mainProgram attribute, I'm not sure we want that.. Well wouldn't matter if nobody uses it except for cp I guess.

Anyway, I've managed to build the go module with pnpm inside after trying again (not sure why it didn't find the deps last time I tried), it's gone.
Hopefully that'll allow the update bot to build updates automatically next time, I was thinking it had troubles updating hashes in two separate files in lockstep.
