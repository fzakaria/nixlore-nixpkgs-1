From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmo-[bsc,bts,ggsn,sgsn,hlr]: add mainProgram to meta
Date: Tue, 18 Jun 2024 17:29:42 +0000
Message-ID: <317778.rc1644825241@nixpkgs.nixlore.dev>
In-Reply-To: <317778.r2126113597@nixpkgs.nixlore.dev>
References: <317778@nixpkgs.nixlore.dev> <317778.r2126113597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317778#discussion_r1644825241
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/osmocom/osmo-bts/default.nix b/pkgs/servers/osmocom/osmo-bts/default.nix
> @@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.agpl3Plus;
>      maintainers = with lib.maintainers; [ janik ];
>      platforms = lib.platforms.linux;
> +    mainProgram = "osmo-bts";

```suggestion
    mainProgram = "osmo-bts-virtual";
```
there is no osmo-bts, just osmo-bts-virtual and osmo-bts-omldummy. You probably want osmo-bts-virtual so I'd write that here.
