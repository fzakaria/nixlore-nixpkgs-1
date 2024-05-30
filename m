From: "mogeko" <mogeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: update and release packages by official release channels
Date: Thu, 30 May 2024 02:36:15 +0000
Message-ID: <315599.rc1619752032@nixpkgs.nixlore.dev>
In-Reply-To: <315599.rc1619378450@nixpkgs.nixlore.dev>
References: <315599@nixpkgs.nixlore.dev> <315599.rc1619378450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315599#discussion_r1619752032
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -1,79 +1,35 @@
> [...]
> +
> +  rke2_1_29 = common ((import ./1_29/versions.nix) // {
> +    updateScript = [ ./update-script.sh "v1.29" ];
> +  }) extraArgs;
> +
> +  rke2_1_30 = common ((import ./1_30/versions.nix) // {
> +    updateScript = [ ./update-script.sh "v1.30" ];
> +  }) extraArgs;

If I understand correctly, do you mean that we should only keep `rke2_stable`, `rke2_latest` and `rke2_testing`?
