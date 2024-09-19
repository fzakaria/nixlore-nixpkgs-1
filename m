From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Thu, 19 Sep 2024 11:58:13 +0000
Message-ID: <341643.rc1766701984@nixpkgs.nixlore.dev>
In-Reply-To: <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1766701984
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    sed -i '/GIT_/d' CMakeLists.txt
> +  '';
> +
> +  preBuild = ''
> +    mkdir -p build
> +    export ALIVE2_HOME=$PWD
> +    export LLVM2_HOME=$PWD/${llvm_18}
> +    export LLVM2_BUILD=$LLVM2_HOME/build

Use `env` here.
