From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add kplex v1.4
Date: Fri, 19 Jan 2024 00:55:03 +0000
Message-ID: <280084.rc1458158630@nixpkgs.nixlore.dev>
In-Reply-To: <280084.patch.55961341e39e@nixpkgs.nixlore.dev>
References: <280084@nixpkgs.nixlore.dev> <280084.patch.55961341e39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280084#discussion_r1458158630
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kp/kplex/package.nix b/pkgs/by-name/kp/kplex/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo =  "kplex";
> +    rev = "v${version}";
> +    hash = "sha256-sps9l238hGLJ673kewFH8fOJw0HphEkZbJ+VUIzxC+o=";
> +  };
> +
> +  installPhase = ''
> +    install -D -m 0555 kplex $out/bin/kplex
> +  '';

The install changes are optional, but the hooks should be there.

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 kplex -t $out/bin
    runHook postInstall
  '';
```
