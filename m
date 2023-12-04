From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-bamboo: init at 1.0.4
Date: Mon, 04 Dec 2023 00:26:45 +0000
Message-ID: <265085.rc1413250581@nixpkgs.nixlore.dev>
In-Reply-To: <265085.patch.e673ae140593@nixpkgs.nixlore.dev>
References: <265085@nixpkgs.nixlore.dev> <265085.patch.e673ae140593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265085#discussion_r1413250581
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-bamboo.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    fcitx5
> +    extra-cmake-modules
> +  ];
> +
> +  env.GOCACHE = "/tmp/go-cache";

```suggestion
  preConfigure = ''
    export GOCACHE = "$TMPDIR/go-cache";
  '';
```
