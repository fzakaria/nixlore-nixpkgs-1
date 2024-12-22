From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 22 Dec 2024 21:01:14 +0000
Message-ID: <367433.rc1895056560@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1895040086@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1895040086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1895056560
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1009,57 +1024,94 @@ in {
> [...]
> +          #        for php. This is currently necessary as the unit runs as root.
> +          preStart = ''
> +            umask 0077
> +            # NOTE: The phpfpm runtime directory is currently preserved
> +            #       between restarts.
> +            rm -rf /run/phpfpm/nextcloud-credentials/
> +            mkdir -p /run/phpfpm/nextcloud-credentials/
> +            cp $CREDENTIALS_DIRECTORY/* /run/phpfpm/nextcloud-credentials/

As per my comment above the files are not readable by the nextcloud user.

```
$ pwd
/run/credentials/phpfpm-nextcloud.service
$ ls -lah
total 4.0K
dr-x------  2 root root  60 Dec 22 20:58 .
drwxr-xr-x 11 root root 220 Dec 22 20:58 ..
-r--------  1 root root   7 Dec 22 20:58 dbpass
```
