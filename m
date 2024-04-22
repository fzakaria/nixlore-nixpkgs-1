From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: expose UsePAM and PrintMotd as options
Date: Mon, 22 Apr 2024 17:54:32 +0000
Message-ID: <305742.rc1575160010@nixpkgs.nixlore.dev>
In-Reply-To: <305742.patch.3fd9ef4b4094@nixpkgs.nixlore.dev>
References: <305742@nixpkgs.nixlore.dev> <305742.patch.3fd9ef4b4094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305742#discussion_r1575160010
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -346,6 +346,7 @@ in
>                  violates the privacy of users and is not recommended.
>                '';
>              };
> +            UsePAM = mkEnableOption "PAM authentication" // { default = true; };

Can I suggest to also move the `PrintMotd` flag from the hardcoded part of the config? As it is currently expected to have it handled via PAM, someone disabling it might want to re-enable it.
