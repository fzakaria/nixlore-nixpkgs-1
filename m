From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 12:08:55 +0000
Message-ID: <315274.rc1617129701@nixpkgs.nixlore.dev>
In-Reply-To: <315274@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r1617129701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/windows-fonts/default.nix b/pkgs/data/fonts/windows-fonts/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +              + name
> +              + ''
> +                /share/fonts/truetype/*.{ttf,ttc} $out/share/fonts/truetype
> +                              install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf -t $''
> +              + name
> +              + ''
> +                /share/licenses
> +              ''

```suggestion
              ''
                install -Dm644 ${source.${name}} -t ${name}/share/fonts/truetype
                ln -s ${name}/share/fonts/truetype/*.{ttf,ttc} $out/share/fonts/truetype
                install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf -t ${name}/share/licenses
              ''
```
if this is wrong, then it just proves that the code before was not easy to understand
