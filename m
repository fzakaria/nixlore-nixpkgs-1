From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exhibit: 1.2.0 -> 1.4.1
Date: Wed, 01 Jan 2025 18:01:20 +0000
Message-ID: <369684.rc1900439574@nixpkgs.nixlore.dev>
In-Reply-To: <369684.patch.c594b096971a@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev> <369684.patch.c594b096971a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684#discussion_r1900439574
X-GitHub-Login: Atemu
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

We should not disregard a user's XDG_DATA_HOME preference and hard code it to some path.

If the upstream code is this simply/dumb, please just patch it to do the right thing instead (create subdir under XDG_DATA_HOME and use that).
