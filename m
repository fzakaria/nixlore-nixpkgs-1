From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv, steam: fix privateTmp for sddm, make privateTmp overrideable
Date: Thu, 21 Dec 2023 16:49:28 +0000
Message-ID: <275857.rc1434299122@nixpkgs.nixlore.dev>
In-Reply-To: <275857.rc1434296670@nixpkgs.nixlore.dev>
References: <275857@nixpkgs.nixlore.dev> <275857.rc1434296670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275857#discussion_r1434299122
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

On the other hand, there's no reason *to* do it when `privateTmp` is false, either. This way it's a complete noop for other `buildFHSEnv` packages, rather than a potential source of behavior changes. Just in case someone's doing their own additional binds that it might interfere with, or something.
