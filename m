From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/faster-whisper: set model download path
Date: Mon, 29 Apr 2024 08:06:11 +0000
Message-ID: <307664.rc1582676866@nixpkgs.nixlore.dev>
In-Reply-To: <307664.patch.b3441df51b4a@nixpkgs.nixlore.dev>
References: <307664@nixpkgs.nixlore.dev> <307664.patch.b3441df51b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307664#discussion_r1582676866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -119,6 +119,8 @@ in
>          wantedBy = [
>            "multi-user.target"
>          ];
> +        # https://github.com/rhasspy/wyoming-faster-whisper/issues/27
> +        environment."HF_HUB_CACHE" = "/tmp";

In that case, please set `serviceConfig.PrivateTemp = true` as well.
