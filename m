From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitter: unstable-2023-10-31 -> unstable-2023-12-03 (guest accounts support)
Date: Wed, 20 Dec 2023 09:11:24 +0000
Message-ID: <275439.rc1432447488@nixpkgs.nixlore.dev>
In-Reply-To: <275439.rc1432426723@nixpkgs.nixlore.dev>
References: <275439@nixpkgs.nixlore.dev> <275439.rc1432426723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275439#discussion_r1432447488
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

Ah right, `DynamicUser` does create problems with secret management. I guess `LoadCredential` is the most sane way to work around this. Looks good!
