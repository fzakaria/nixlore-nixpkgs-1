From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Mon, 21 Oct 2024 04:45:49 +0000
Message-ID: <342933.rc1808096869@nixpkgs.nixlore.dev>
In-Reply-To: <342933.rc1808072184@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.rc1808072184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1808096869
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/rime-data
> +    rm -rf ./others
> +    cp -r ./* $out/share/rime-data

I agree that name collision is bad.

I notice that there are more file name collisions between `rime-ice` and `rime-data`, such as `double_pinyin_flypy.schema.yaml`.  It seems much work is needed to avoid collisions completely.  Maybe `rime-ice` is not supposed to be used together with `rime-data`.

---

Collisions can be found in the build log of `pkgs.symlinkJoin { name = "ibus-rime-data"; paths = [ pkgs.rime-ice pkgs.rime-data ]; }`.
