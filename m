From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Wed, 29 Nov 2023 22:39:50 +0000
Message-ID: <269444.rc1409947652@nixpkgs.nixlore.dev>
In-Reply-To: <269444.rc1409716096@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.rc1409716096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1409947652
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -1,79 +1,73 @@
> [...]
>      NICE=$(type -P nice)
> -    sed "s_/usr/bin/nice_''${NICE}_" -i src/jobs/meltjob.cpp src/jobs/ffmpegjob.cpp
> +    sed "s_nice_''${NICE}_" -i src/jobs/abstractjob.cpp
>    '';
>  
> +  patches = [
> +    # remove when updating to 23.11
> +    ./dont-shadow-final-properties.patch

Can it be fetched instead of vendoring it?
