From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Wed, 25 Oct 2023 19:06:30 +0000
Message-ID: <263375.rc1372208864@nixpkgs.nixlore.dev>
In-Reply-To: <263375.patch.3b2c8bc52e12@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.patch.3b2c8bc52e12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1372208864
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pq/pqos-wrapper/package.nix b/pkgs/by-name/pq/pqos-wrapper/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    group = "sosy-lab";
> +    owner = "software";
> +    repo = pname;
> +    rev = "ce816497a07dcb4b931652b98359e4601a292b15";
> +    hash = "sha256-SaYr6lVucpJjVtGgxRbDGYbOoBwdfEDVKtvD+M1L0o4=";
> +  };
> +
> +  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.getLib intel-cmt-cat}/lib" ];

Maybe this would be better?

```suggestion
  makeWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ intel-cmt-cat ]}" ];
```
