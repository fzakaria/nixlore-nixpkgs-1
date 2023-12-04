From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hound: adopt, rework, cleanup
Date: Mon, 04 Dec 2023 16:42:30 +0000
Message-ID: <268983.rc1414186475@nixpkgs.nixlore.dev>
In-Reply-To: <268983.rc1405352204@nixpkgs.nixlore.dev>
References: <268983@nixpkgs.nixlore.dev> <268983.rc1405352204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268983#discussion_r1414186475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -288,7 +288,7 @@ in
>        telegraf = 256;
>        gitlab-runner = 257;
>        postgrey = 258;
> -      hound = 259;
> +      # hound = 259; # unused, removed 2023-11-21

DynamicUser doesn't work that well for services that store some amount of data. My hound is 4.3GB big and chowning that on every startup would take a second or two.

Also I don't think people are backing up their hound index. It is just a search index which gets recreated if it doesn't exist, so there is no data worth backing up and I have excluded it from my backups.
