From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv, steam: fix privateTmp for sddm, make privateTmp overrideable
Date: Thu, 21 Dec 2023 17:17:23 +0000
Message-ID: <275857.rc1434326092@nixpkgs.nixlore.dev>
In-Reply-To: <275857.rc1434296670@nixpkgs.nixlore.dev>
References: <275857@nixpkgs.nixlore.dev> <275857.rc1434296670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275857#discussion_r1434326092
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

I'm not sure there's anything to be done about that, really. And without a clear alternate path to take atm, I'd lean toward getting sddm users able to run steam again rather than trying to figure it out right now.

It feels to me like all those code paths are pretty necessary. As much as simplifying would be nice, I just don't see how.
