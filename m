From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Fri, 01 Dec 2023 01:02:57 +0000
Message-ID: <269767.rc1411480827@nixpkgs.nixlore.dev>
In-Reply-To: <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1411480827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/package.nix b/pkgs/by-name/ha/haredo/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    scdoc
> +  ];
> +
> +  preBuild = ''
> +    HARECACHE="$(mktemp -d --tmpdir harecache.XXXXXXXX)"
> +    export HARECACHE
> +    export PREFIX=${builtins.placeholder "out"}
> +  '';

This doesn't need to be in the hook?
