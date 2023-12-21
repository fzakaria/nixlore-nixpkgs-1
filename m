From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv, steam: fix privateTmp for sddm, make privateTmp overrideable
Date: Thu, 21 Dec 2023 16:55:17 +0000
Message-ID: <275857.rc1434304694@nixpkgs.nixlore.dev>
In-Reply-To: <275857.rc1434296670@nixpkgs.nixlore.dev>
References: <275857@nixpkgs.nixlore.dev> <275857.rc1434296670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275857#discussion_r1434304694
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -187,6 +187,13 @@ let
>        x11_args+=(--ro-bind-try "$local_socket" "$local_socket")
>      fi
>  
> +    ${lib.optionalString privateTmp ''
> +    # sddm places XAUTHORITY in /tmp
> +    if [[ "$XAUTHORITY" == /tmp/* ]]; then

Flatpak's goal is to make a fixed environment as independent as possible from desktop environment and other such concerns, `buildFHSEnv`'s isn't really. The more we make things look like they would with the same software on a normal linux distro, the better. And normal for an sddm-started X11 session is having `XAUTHORITY` in `/tmp`.
