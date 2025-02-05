From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: update apps, move notify_push app into `nextcloud-notify_push` package
Date: Wed, 05 Feb 2025 10:38:56 +0000
Message-ID: <379558.rc1942633669@nixpkgs.nixlore.dev>
In-Reply-To: <379558.patch.b8eb9480dc30@nixpkgs.nixlore.dev>
References: <379558@nixpkgs.nixlore.dev> <379558.patch.b8eb9480dc30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379558#discussion_r1942633669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
> @@ -3,10 +3,14 @@
> [...]
> +  fetchNextcloudApp,
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "notify_push";
> +
> +  # NOTE: make sure this is compatible with all Nextcloud versions
> +  # in nixpkgs!

Maybe we can link https://github.com/nextcloud/notify_push/blob/main/appinfo/info.xml#L30 ?

They seem to support a very wide range so hopefully this doesn't become a problem.
