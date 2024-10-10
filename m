From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.7.8
Date: Thu, 10 Oct 2024 12:54:52 +0000
Message-ID: <347630.rc1795370940@nixpkgs.nixlore.dev>
In-Reply-To: <347630.patch.41e54e13accb@nixpkgs.nixlore.dev>
References: <347630@nixpkgs.nixlore.dev> <347630.patch.41e54e13accb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347630#discussion_r1795370940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    "-w"
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make PREFIX=$out
> +    runHook postBuild
> +  '';

Why not use makeFlags and installFlags?
