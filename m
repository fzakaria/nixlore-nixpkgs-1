From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Sun, 27 Oct 2024 15:22:30 +0000
Message-ID: <346776.rc1818123245@nixpkgs.nixlore.dev>
In-Reply-To: <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev> <346776.patch.2ad694fff9ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#discussion_r1818123245
X-GitHub-Login: Ma27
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

Sorry for missing this before, but when taking a look at `${pkgs.nginx}/conf/uwsgi_params`, I see:

```
uwsgi_param  REMOTE_ADDR        $remote_addr;
uwsgi_param  REMOTE_PORT        $remote_port;
uwsgi_param  SERVER_PORT        $server_port;
uwsgi_param  SERVER_NAME        $server_name;
```

Are you sure `uwsgi_param` is the correct thing here?
For instance, https://stackoverflow.com/questions/51207346/missing-nginx-headers-in-uwsgi-application-flask/51207405#51207405 says that you'd have to prefix the values here with `HTTP_`.

EDIT: according to https://github.com/pallets/werkzeug/issues/1465#issuecomment-469722847 it also must be all uppercase.
