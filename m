From: "piotr152" <piotr152@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix systemd user service
Date: Sun, 17 Mar 2024 23:00:22 +0000
Message-ID: <295918.rc1527635180@nixpkgs.nixlore.dev>
In-Reply-To: <295918.rc1527605932@nixpkgs.nixlore.dev>
References: <295918@nixpkgs.nixlore.dev> <295918.rc1527605932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295918#discussion_r1527635180
X-GitHub-Login: piotr152
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -163,6 +163,10 @@ stdenv'.mkDerivation rec {
>        --replace '@PROJECT_NAME@' 'Sunshine' \
>        --replace '@PROJECT_DESCRIPTION@' 'Self-hosted game stream host for Moonlight' \
>        --replace '/usr/bin/env systemctl start --u sunshine' 'sunshine'
> +
> +    substituteInPlace packaging/linux/sunshine.service.in \
> +      --replace '@PROJECT_DESCRIPTION@' 'Self-hosted game stream host for Moonlight' \

I changed --replace to --subst-var-by in the latest commit.
