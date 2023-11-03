From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Enable networkd by default
Date: Fri, 03 Nov 2023 08:56:12 +0000
Message-ID: <264967.rc1381319508@nixpkgs.nixlore.dev>
In-Reply-To: <264967.patch.34e8f58cb3da@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev> <264967.patch.34e8f58cb3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967#discussion_r1381319508
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -42,6 +42,9 @@ with lib;
>        description = "djbdns tinydns server";
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network.target" ];
> +      # Ensure that pdns-recursor can bind port 53 before systemd-resolved's stub resolver attempts to.

```suggestion
      # Ensure that tinydns can bind port 53 before systemd-resolved's stub resolver attempts to.
```
