From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: ReadWriteDirectories -> ReadWritePaths
Date: Mon, 06 May 2024 19:25:08 +0000
Message-ID: <309424.rc1591458875@nixpkgs.nixlore.dev>
In-Reply-To: <309424.rc1591383735@nixpkgs.nixlore.dev>
References: <309424@nixpkgs.nixlore.dev> <309424.rc1591383735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309424#discussion_r1591458875
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -108,6 +108,9 @@ in
>            Environment = "HOME=%S/step-ca";
>            WorkingDirectory = ""; # override upstream
>            ReadWriteDirectories = ""; # override upstream
> +          # systemd renamed the above to `ReadWritePaths`, but upstream
> +          # still uses `ReadWriteDirectories`, and it is unclear if the
> +          # override works when the alias is used.

Thanks, I'll use that then!
