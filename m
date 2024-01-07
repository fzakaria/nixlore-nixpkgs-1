From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-screenshot: init at unstable-2023-11-08
Date: Sun, 07 Jan 2024 20:15:33 +0000
Message-ID: <266367.rc1444065789@nixpkgs.nixlore.dev>
In-Reply-To: <266367.patch.1dfceaa09d3b@nixpkgs.nixlore.dev>
References: <266367@nixpkgs.nixlore.dev> <266367.patch.1dfceaa09d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266367#discussion_r1444065789
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-screenshot/package.nix b/pkgs/by-name/co/cosmic-screenshot/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pop-os/cosmic-screenshot";
> +    description = "Screenshot tool for the COSMIC Desktop Environment";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ nyanbinary ];
> +    platforms = platforms.linux;
> +  };

```
nix-repl> lib.getExe cosmic-screenshot
trace: warning: getExe: Package cosmic-screenshot-unstable-2023-11-08 does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away.
```

```suggestion
    mainProgram = "cosmic-screenshot";
  };
```
