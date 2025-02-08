From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Sat, 08 Feb 2025 19:30:47 +0000
Message-ID: <367552.rc1947934349@nixpkgs.nixlore.dev>
In-Reply-To: <367552.rc1947899082@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.rc1947899082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1947934349
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
> @@ -68,6 +68,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonBool "nvidia_suspend_fix" false)
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace extra/gpu-screen-recorder.service \
> +      --replace-fail "ExecStart=gpu-screen-recorder" "ExecStart=$out/bin/gpu-screen-recorder"
> +  '';
> +

Nice catch! While we are here, mind reviewing #367548? :)
