From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 19:31:32 +0000
Message-ID: <261867.rc1366019615@nixpkgs.nixlore.dev>
In-Reply-To: <261867.rc1366009593@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev> <261867.rc1366009593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#discussion_r1366019615
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -326,18 +326,33 @@ in
> [...]
>        # during migrations
>        bindsTo = [ "paperless-scheduler.service" ];
>        after = [ "paperless-scheduler.service" ];
> +      preStart = ''
> +        if [ ! -f "${secretKeyFile}" ]; then
> +          (
> +            umask 0377
> +            head /dev/urandom | tr -dc A-Za-z0-9 | head -c64 > "${secretKeyFile}"

How about
```console
tr -dc A-Za-z0-9 </dev/urandom | head -c64 >"${secretKeyFile}"
```
