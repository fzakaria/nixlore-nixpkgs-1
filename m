From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textidote: init at 0.8.3
Date: Wed, 19 Jun 2024 19:16:58 +0000
Message-ID: <321054.rc1646616792@nixpkgs.nixlore.dev>
In-Reply-To: <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
References: <321054@nixpkgs.nixlore.dev> <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321054#discussion_r1646616792
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    homepage = "https://sylvainhalle.github.io/textidote/";
> +    downloadPage = "https://github.com/sylvainhalle/textidote/releases";
> +    description = "Correction tool for LaTeX documents";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ magneticflux- ];
> +    mainProgram = "textidote";
> +    platforms = jdk11.meta.platforms;
> +  };

```suggestion
  meta = {
    homepage = "https://sylvainhalle.github.io/textidote/";
    downloadPage = "https://github.com/sylvainhalle/textidote/releases";
    description = "Correction tool for LaTeX documents";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ magneticflux- ];
    mainProgram = "textidote";
    inherit (jdk11.meta) platforms;
  };
```
