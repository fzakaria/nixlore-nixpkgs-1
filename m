From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Mon, 18 Nov 2024 12:43:35 +0000
Message-ID: <346776.rc1846521295@nixpkgs.nixlore.dev>
In-Reply-To: <346776.rc1818123245@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.rc1818123245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1846521295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -94,14 +94,16 @@ let
> [...]
> -    proxy_set_header        X-Forwarded-Server $host;
> +  recommendedProxyHeader = command: pkgs.writeText "nginx-recommended-${command}-headers.conf" ''
> +    ${command}        Host $host;
> +    ${command}        X-Real-IP $remote_addr;
> +    ${command}        X-Forwarded-For $proxy_add_x_forwarded_for;
> +    ${command}        X-Forwarded-Proto $scheme;
> +    ${command}        X-Forwarded-Host $host;
> +    ${command}        X-Forwarded-Server $host;

Good catch. I must admit I didn't e2e test this with my other branch since creation. 😓
