From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.7.2 -> 0.7.3 (fixes build)
Date: Tue, 21 Nov 2023 18:57:42 +0000
Message-ID: <265404.rc1401037933@nixpkgs.nixlore.dev>
In-Reply-To: <265404.rc1391352410@nixpkgs.nixlore.dev>
References: <265404@nixpkgs.nixlore.dev> <265404.rc1391352410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265404#discussion_r1401037933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -28,6 +28,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    nix.settings.extra-allowed-users = [ "harmonia" ];

Not caching in nix itself, but that the namespace doesn't know about the user.

I think it only happened when actually trying to download things and it didn't throw any error and just never found any store entry.

see https://github.com/nix-community/harmonia/issues/106

I had some trouble reproducing it first but I figured it out: The Requires=nix-daemon.socket enforces that the nix-daemon is running before harmonia is running. If I remove that again and first start harmonia and the the nix-daemon I am only greated with missed hash like in the linked issue
