From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vors: init at 3.1.0
Date: Sat, 05 Apr 2025 10:41:15 +0000
Message-ID: <395233.rc2029837085@nixpkgs.nixlore.dev>
In-Reply-To: <395233.patch.bb4541c6a34c@nixpkgs.nixlore.dev>
References: <395233@nixpkgs.nixlore.dev> <395233.patch.bb4541c6a34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395233#discussion_r2029837085
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out"/bin
> +    cp -f bin/* "$out"/bin
> +    chmod 755 "$out"/bin/*

Could use GNU `install` here.
