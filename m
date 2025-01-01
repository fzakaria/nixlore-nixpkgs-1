From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exhibit: 1.2.0 -> 1.4.1
Date: Wed, 01 Jan 2025 18:08:05 +0000
Message-ID: <369684.rc1900440262@nixpkgs.nixlore.dev>
In-Reply-To: <369684.rc1900439574@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev> <369684.rc1900439574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684#discussion_r1900440262
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exhibit/package.nix b/pkgs/by-name/ex/exhibit/package.nix
> @@ -9,24 +9,31 @@
> [...]
> +    hash = "sha256-/dug7U8ei+gSdepILLqhnoIBhZ5QZePkREtCUl4p1Hs=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace src/logger_lib.py src/window.py \
> +      --replace-warn 'os.environ["XDG_DATA_HOME"]' 'os.environ.get("XDG_DATA_HOME", os.path.expanduser("~/.local/share"))'
> +  '';
> +

I am not disregarding, I am adding a fallback.

If the variable is defined it will use the original value.
