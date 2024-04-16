From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gonic: 0.15.2 -> 0.16.4
Date: Tue, 16 Apr 2024 20:48:58 +0000
Message-ID: <299762.rc1567925992@nixpkgs.nixlore.dev>
In-Reply-To: <299762.patch.f7c740853dcc@nixpkgs.nixlore.dev>
References: <299762@nixpkgs.nixlore.dev> <299762.patch.f7c740853dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299762#discussion_r1567925992
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gonic.nix b/nixos/tests/gonic.nix
> @@ -2,11 +2,17 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    name = "gonic";
>  
>    nodes.machine = { ... }: {
> +    systemd.tmpfiles.rules = [
> +      "d /tmp/music"
> +      "d /tmp/podcast"
> +      "d /tmp/playlists"
> +    ];

please instead use the new [systemd.tmpfiles.settings](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=systemd.tmpfiles.settings)
