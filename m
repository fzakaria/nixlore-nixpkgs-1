From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitter: unstable-2023-10-31 -> unstable-2023-12-03 (guest accounts support)
Date: Wed, 20 Dec 2023 09:06:34 +0000
Message-ID: <275439.rc1432442189@nixpkgs.nixlore.dev>
In-Reply-To: <275439.rc1432426723@nixpkgs.nixlore.dev>
References: <275439@nixpkgs.nixlore.dev> <275439.rc1432426723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275439#discussion_r1432442189
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -333,8 +350,12 @@ in
>          after = [ "network-online.target" ];
>          serviceConfig = {
>            DynamicUser = true;
> +          LoadCredential="guestAccountsFile:${cfg.guestAccounts}";

Mostly to avoid storing the credentials in the nix store

For some reason, Nitter upstream doesn't have the credential path file as a part of the overall config, and only reads the path defined in the ENV variable.

For folks with a proper secret management setup via agenix or something similar, it should be easy to specify a file path.

For those who don't care about it being present in the nix store, they can just write a file and provide the path

This is also helpful to work around some chown shenanigans that `DynamicUser` creates (where you have a chicken and egg problem for trying to make the file visible to the systemd unit, since the user only exists when the service is started, but the service can't start without the file being present).

I borrowed this from https://github.com/NixOS/nixpkgs/blob/9ee63abe2cbeea5bf15f319a0a5aaf0919fe22e8/nixos/modules/services/networking/nix-serve.nix#L88

Open to any other sane changes as well, can't promise this is the definitive way to do this
