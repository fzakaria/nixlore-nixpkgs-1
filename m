From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-folders: init at unstable-2023-03-18
Date: Thu, 18 Jan 2024 18:36:21 +0000
Message-ID: <280975.rc1457842912@nixpkgs.nixlore.dev>
In-Reply-To: <280975.r1830339862@nixpkgs.nixlore.dev>
References: <280975@nixpkgs.nixlore.dev> <280975.r1830339862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280975#discussion_r1457842912
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/sweet-folders/default.nix b/pkgs/data/icons/sweet-folders/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/icons
> +    rm -r img LICENSE *.md
> +    cp -r . $out/share/icons/

Maybe it would be more maintainable to use inclusion rather than exclusion, in case more metafiles are added in the future?

```suggestion
    cp -r Sweet-* $out/share/icons/
```
