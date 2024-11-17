From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unarc: init at 0-unstable-2020-06-05
Date: Sun, 17 Nov 2024 16:20:59 +0000
Message-ID: <322687.rc1845513765@nixpkgs.nixlore.dev>
In-Reply-To: <322687.patch.a34426699b71@nixpkgs.nixlore.dev>
References: <322687@nixpkgs.nixlore.dev> <322687.patch.a34426699b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322687#discussion_r1845513765
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unarc/package.nix b/pkgs/by-name/un/unarc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "adc333d6cdd76d72da254cc80d766fbbcc683c95";
> +    hash = "sha256-ysOei44P3K+aA+h73DuHlgwTKqQx/Xq8z+DefB6Qhcs=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace 'CUI.h' \
> +      --replace 'fgets(answer, 256, stdin);' 'if (!fgets (answer, 256, stdin)) return FALSE;' \
> +      --replace 'printf (help)' 'printf ("%s", help)'

```suggestion
      --replace-fail 'fgets(answer, 256, stdin);' 'if (!fgets (answer, 256, stdin)) return FALSE;' \
      --replace-fail 'printf (help)' 'printf ("%s", help)'
```
