From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 08:03:28 +0000
Message-ID: <325824.rc1671814435@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1671716667@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1671716667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1671814435
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Web client for Ente Photos";
> +    homepage = "https://ente.io/";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ surfaceflinger pinpox ];
> +    mainProgram = "web";

No executable as far as I can tell, just outputs a directory with stuff to put on a webserver. I took inspiration from other packages like zabbix or vaultwarden that have a separate package for the web frontend. I would like to expose it as separate top-level package not tied to the module, since it can make sense to put the front- and backend on different machines.

The module is mainly for the backend. I could add an option for hosting the frontend aswell, but I don't want to tie it to  a specific web-server. Lot's of people use nginx, I use caddy e.g. I would prefer getting the packages done first since they are easier to review/maintain and see later how to provide a proper module with nixos tests included.
