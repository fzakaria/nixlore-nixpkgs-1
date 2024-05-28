From: "Sobte" <Sobte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 17:18:00 +0000
Message-ID: <315274.rc1617653307@nixpkgs.nixlore.dev>
In-Reply-To: <315274.rc1617129701@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev> <315274.rc1617129701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r1617653307
X-GitHub-Login: Sobte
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

My source code is this:

```nix
''install -Dm644 ${source.${name}} -t $'' + name + ''/share/fonts/truetype
  ln -s $'' + name + ''/share/fonts/truetype/*.{ttf,ttc} $out/share/fonts/truetype
  install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf -t $'' + name + '' /share/licenses
''
```

Because it needs to go through nixfmt-rfc-style, it becomes commit like this, I tried to change it, it should be much better if I declare a variable.

Current Code:
```nix
let
  outHome = "$" + name;
in
(''
  install -Dm644 ${source.${name}} -t ${outHome}/share/fonts/truetype
  ln -s ${outHome}/share/fonts/truetype/*.{ttf,ttc} $out/share/fonts/truetype
  install -Dm644 Windows/System32/Licenses/neutral/*/*/license.rtf -t ${outHome}/share/licenses
'')
```
