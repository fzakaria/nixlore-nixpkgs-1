From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forecast: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 08:45:50 +0000
Message-ID: <340297.rc1772925358@nixpkgs.nixlore.dev>
In-Reply-To: <340297.rc1759652797@nixpkgs.nixlore.dev>
References: <340297@nixpkgs.nixlore.dev> <340297.rc1759652797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340297#discussion_r1772925358
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    VERGEN_GIT_COMMIT_DATE = commitDate;
> +    VERGEN_GIT_SHA = src.rev;
> +  };
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/${meta.mainProgram} \
> +      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
> +      --prefix LD_LIBRARY_PATH : "${

sandro means this:

```
nativeBuildInputs = [ autoPatchelfHook ];

runtimeDependencies = [ libxkbcommon wayland ];
```
