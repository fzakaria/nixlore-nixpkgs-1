From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Run0
Date: Wed, 09 Jul 2025 02:40:40 +0000
Message-ID: <423642.rc2193888787@nixpkgs.nixlore.dev>
In-Reply-To: <423642.patch.0969c56af92a@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev> <423642.patch.0969c56af92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642#discussion_r2193888787
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -151,6 +151,7 @@
>    withQrencode ? true,
>    withRemote ? !stdenv.hostPlatform.isMusl,
>    withResolved ? true,
> +  withRun0 ? false,

Why would it be false by default? Actually, why would you even remove it in the first place? As @ElvishJerrico said, it is pointless to remove `run0` from systemd, as it is only a different CLI for `systemd-run`, which is the real privilege escalator.
