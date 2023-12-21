From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv, steam: fix privateTmp for sddm, make privateTmp overrideable
Date: Thu, 21 Dec 2023 16:51:23 +0000
Message-ID: <275857.rc1434301010@nixpkgs.nixlore.dev>
In-Reply-To: <275857.rc1434296670@nixpkgs.nixlore.dev>
References: <275857@nixpkgs.nixlore.dev> <275857.rc1434296670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275857#discussion_r1434301010
X-GitHub-Login: K900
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

Hmm, I looked at what flatpak is doing, and they're just copying the cookie to a file: https://github.com/flatpak/flatpak/blob/65bc369a9f7851cc1344d2a767b308050cd66fe3/common/flatpak-run-x11.c#L302-L326

Maybe we should also do that?
