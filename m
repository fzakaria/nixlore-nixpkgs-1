From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stargazer: module bug fix and hardening
Date: Sat, 01 Jun 2024 19:05:02 +0000
Message-ID: <294795.rc1623266935@nixpkgs.nixlore.dev>
In-Reply-To: <294795.patch.be1336d8b84b@nixpkgs.nixlore.dev>
References: <294795@nixpkgs.nixlore.dev> <294795.patch.be1336d8b84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294795#discussion_r1623266935
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/stargazer.nix b/nixos/tests/web-servers/stargazer.nix
> @@ -112,16 +112,43 @@ in
> [...]
>    testScript = { nodes, ... }: ''
>      geminiserver.wait_for_unit("scgi_server")
>      geminiserver.wait_for_open_port(1099)
>      geminiserver.wait_for_unit("stargazer")
> -    geminiserver.wait_for_open_port(1965)
> +    geminiserver.wait_for_unit("stargazer")
> +    cgiTestServer.wait_for_open_port(1965)
> +    cgiTestServer.wait_for_open_port(1965)

why are these lines duplicated?
