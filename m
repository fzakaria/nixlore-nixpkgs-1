From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/munin: fix two issues with extraAutoPlugins
Date: Tue, 24 Oct 2023 20:49:19 +0000
Message-ID: <261544.rc1370795262@nixpkgs.nixlore.dev>
In-Reply-To: <261544.patch.b78816eda2f1@nixpkgs.nixlore.dev>
References: <261544@nixpkgs.nixlore.dev> <261544.patch.b78816eda2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261544#discussion_r1370795262
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -96,15 +96,23 @@ let
>  
>    # Use the appropriate intern-fn to copy the plugins into the store and patch
>    # them afterwards in an attempt to get them to run on NixOS.
> +  # This is a bit hairy because we can't just fix shebangs; lots of munin plugins
> +  # hardcode paths like /sbin/mount rather than truing $PATH, so we have to look

truing -> trusting?
