From: "lilioid" <lilioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ietf-cli: init at v1.27
Date: Wed, 25 Dec 2024 14:59:49 +0000
Message-ID: <367404.rc1897397015@nixpkgs.nixlore.dev>
In-Reply-To: <367404.rc1897192474@nixpkgs.nixlore.dev>
References: <367404@nixpkgs.nixlore.dev> <367404.rc1897192474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367404#discussion_r1897397015
X-GitHub-Login: lilioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ietf-cli/package.nix b/pkgs/by-name/ie/ietf-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +  buildInputs = [ rsync ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin/
> +    install -p ./ietf $out/bin/ietf

ahh i see. I thought I needed it for reproducibility but you're right, the timestamp is set to 01.01.1970 in the output regardless of the `-p` flag.
I've applied the suggestion.
