From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Sat, 26 Oct 2024 05:59:18 +0000
Message-ID: <350085.rc1817694937@nixpkgs.nixlore.dev>
In-Reply-To: <350085.rc1817398371@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev> <350085.rc1817398371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#discussion_r1817694937
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -191,6 +189,10 @@ in
>            and [](#opt-services.transmission.settings.watch-dir).
>            Note that you may also want to change
>            [](#opt-services.transmission.settings.umask).
> +
> +          If `null`, the home and the download directories become

Then that option is very misleading. If I set it to 755, then I expect other users to be able to read the download directories, which is not the case. This is very unintuitive, and the option descriptions don't mention this anywhere. It took a long while before I figured out what was going on.

It would be nice if we could avoid wasting others' time. What do you suggest?
