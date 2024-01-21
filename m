From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delfin: init at 0.3.0
Date: Sun, 21 Jan 2024 20:59:41 +0000
Message-ID: <275607.rc1461123893@nixpkgs.nixlore.dev>
In-Reply-To: <275607.patch.d8c12720e33c@nixpkgs.nixlore.dev>
References: <275607@nixpkgs.nixlore.dev> <275607.patch.d8c12720e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275607#discussion_r1461123893
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delfin/package.nix b/pkgs/by-name/de/delfin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    (lib.mesonOption "profile" "release")
> +  ];
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
> +
> +  meta = with lib; {

please set `platforms`

Of note from the darwin ofborg build:
```
fatal error: 'epoxy/egl.h' file not found
```
