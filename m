From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inotify-info: init at unstable-2024-01-05
Date: Mon, 05 Feb 2024 22:00:56 +0000
Message-ID: <286538.rc1478955136@nixpkgs.nixlore.dev>
In-Reply-To: <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
References: <286538@nixpkgs.nixlore.dev> <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286538#discussion_r1478955136
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "a7ff6fa62ed96ec5d2195ef00756cd8ffbf23ae1";
> +    sha256 = "sha256-yY+hjdb5J6dpFkIMMUWvZlwoGT/jqOuQIcFp3Dv+qB8=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    cp "_release/inotify-info" "$out/bin/"

`runHook` should be used in phases like this one. If a user wants to override this package to add a `preInstall` or `postInstall` phase, then that phase will be called if it exists.
```suggestion
    runHook preInstall
    install -Dm755 _release/inotify-info $out/bin/inotify-info
    runHook postInstall
```
