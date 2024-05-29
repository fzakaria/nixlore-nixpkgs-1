From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: update and release packages by official release channels
Date: Wed, 29 May 2024 19:29:45 +0000
Message-ID: <315599.rc1619378648@nixpkgs.nixlore.dev>
In-Reply-To: <315599.patch.b9d3fadcce9a@nixpkgs.nixlore.dev>
References: <315599@nixpkgs.nixlore.dev> <315599.patch.b9d3fadcce9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315599#discussion_r1619378648
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -1,79 +1,35 @@
> [...]
> +
> +  rke2_latest = common ((import ./latest/versions.nix) // {
> +    updateScript = [ ./update-script.sh "latest" ];
> +  }) extraArgs;
> +
> +  rke2_testing = common ((import ./testing/versions.nix) // {
> +    updateScript = [ ./update-script.sh "testing" ];
> +  }) extraArgs;

Can you make those aliases of the versions below?
