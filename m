From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible_2_16: fix build, ansible_2_17: use correct version
Date: Wed, 12 Feb 2025 20:05:32 +0000
Message-ID: <381523.rc1953324384@nixpkgs.nixlore.dev>
In-Reply-To: <381523.patch.144ab8d5c4a2@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev> <381523.patch.144ab8d5c4a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523#discussion_r1953324384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7457,14 +7457,38 @@ with pkgs;
> [...]
>      src = oldAttrs.src.override {
>        inherit version;
>        hash = "sha256-WeSqQO1azbTvm789BYkY//k/ZqFJNz2BWciilgRBC9o=";
>      };
> +
> +    postPatch = ''
> +      substituteInPlace lib/ansible/executor/task_executor.py \
> +        --replace "[python," "["

This should also use replace-fail
