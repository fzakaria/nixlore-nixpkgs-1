From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 19:20:57 +0000
Message-ID: <261867.rc1366009593@nixpkgs.nixlore.dev>
In-Reply-To: <261867.patch.63ef0339923b@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev> <261867.patch.63ef0339923b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#discussion_r1366009593
X-GitHub-Login: matrss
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

Now that I look at this again the first head should probably be a cat. The probability that this produces a string shorter than 64 characters should be very very low though.
