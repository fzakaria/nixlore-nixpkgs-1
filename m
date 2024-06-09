From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sun, 09 Jun 2024 15:46:02 +0000
Message-ID: <316731.rc1632327121@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1632321435@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1632321435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1632327121
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/tests.nix b/pkgs/by-name/nu/nuv/tests.nix
> @@ -0,0 +1,17 @@
> [...]
> +{
> +  nativeBuildInputs = [ nuv ];
> +} ''
> +  export TMP_BASE=$(mktemp -d /tmp/.nuv-XXXXX)
> +  export HOME=$TMP_BASE
> +  export NUV_REPO=""
> +  export NUV_ROOT=$TMP_BASE/.nuv/3.0.0/olaris
> +  rm -rf $TMP_BASE/.nuv && \

Yes, these are needed because the "nuv" command attempts to download some tasks from another repository during startup. This is by design. To have the program version without network activity, is needed to emulate the presences of that directory.
