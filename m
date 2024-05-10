From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.paho-mqtt: 1.6.1 -> 2.0.0
Date: Fri, 10 May 2024 23:18:04 +0000
Message-ID: <288219.rc1597294554@nixpkgs.nixlore.dev>
In-Reply-To: <288219.patch.9176dfb9273e@nixpkgs.nixlore.dev>
References: <288219@nixpkgs.nixlore.dev> <288219.patch.9176dfb9273e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288219#discussion_r1597294554
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paho-mqtt/default.nix b/pkgs/development/python-modules/paho-mqtt/default.nix
> @@ -1,42 +1,58 @@
> [...]
>    ];
>  
>    doCheck = !stdenv.isDarwin;
>  
> +  preCheck = ''
> +    ln -s ${testing} paho.mqtt.testing
> +
> +    export PYTHONPATH=".:$PYTHONPATH"

Hold on, isn't this going to cause it to pick up the copy of `paho-mqtt` in the source directory instead of the installed copy?
