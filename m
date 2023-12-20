From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitter: unstable-2023-10-31 -> unstable-2023-12-03 (guest accounts support)
Date: Wed, 20 Dec 2023 08:52:53 +0000
Message-ID: <275439.rc1432426723@nixpkgs.nixlore.dev>
In-Reply-To: <275439.patch.2595f503cd2d@nixpkgs.nixlore.dev>
References: <275439@nixpkgs.nixlore.dev> <275439.patch.2595f503cd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275439#discussion_r1432426723
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -333,8 +350,12 @@ in
>          after = [ "network-online.target" ];
>          serviceConfig = {
>            DynamicUser = true;
> +          LoadCredential="guestAccountsFile:${cfg.guestAccounts}";

Is there any reason why we're using `LoadCredential` here to load a static file?
