From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Sat, 18 Nov 2023 20:51:47 +0000
Message-ID: <265857.rc1398270262@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1398269195@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1398269195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1398270262
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -114,7 +114,7 @@ let
>        check_tables = true;
>  
>        db = {
> -        user = lib.mkDefault "kemal";
> +        user = lib.mkDefault "invidious";

I thought about using `lib.versionAtLeast config.system.stateVersion "23.11"` for this to only default to `"invidious"` for newer setups but 1) the postgres module will just create the new user and change the owner of the existing db to the new user without breakage and 2) externally provisioned databases most likely configure this explicitly anyway. I've added a corresponding entry to the release notes for that. If you want, we can still switch this to check the state version?
