From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.6 -> 2.8.4
Date: Fri, 31 May 2024 18:27:39 +0000
Message-ID: <316076.rc1622809766@nixpkgs.nixlore.dev>
In-Reply-To: <316076.patch.ba913eda2df8@nixpkgs.nixlore.dev>
References: <316076@nixpkgs.nixlore.dev> <316076.patch.ba913eda2df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316076#discussion_r1622809766
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -24,39 +25,42 @@ buildGoModule {
> [...]
>    subPackages = [ "cmd/caddy" ];
>  
>    ldflags = [
> -    "-s" "-w"
> +    "-s"
> +    "-w"
>      "-X github.com/caddyserver/caddy/v2.CustomVersion=${version}"
>    ];

Please add the `nobadger` build tag, as mentioned in the release notes and https://github.com/caddyserver/caddy/pull/6031.

Also see https://github.com/caddyserver/xcaddy/commit/d6f5a3e6c3dd820060bd2ec75c8fa67a6cfddb45 and https://github.com/caddyserver/dist/commit/03b7609b4bd9514c0bd84e9b903e9b8573651d78.

```suggestion

  tags = [
    "nobadger"
  ];

```
