From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 16:45:43 +0000
Message-ID: <282133.rc1460541455@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460541455
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      sed -i -E 's/\\psfig\{figure=([^,]*)\}/\\includegraphics{\1}/' $f
> +    done
> +
> +    for f in "doc/mtt.tex" "doc/tcad.tex" "doc/ug.tex"; do
> +      sed -i -E 's/^\\documentstyle\[(.*)\]\{(.*)\}/\\documentclass[\1]{\2}\n\\usepackage{graphicx}\n\\usepackage{robinspace}/' $f
> +      sed -i -E 's/\\setlength\{\\footheight\}\{.*\}/%/' $f
> +      sed -i -E 's/\\setstretch\{.*\}/%/' $f
> +    done

nit:

```suggestion
    for f in "doc/*.tex" ; do
      sed -i -E $f \
        -e 's/\\special\{psfile=([^,]*),.*scale=([#0-9.]*).*\}/\\includegraphics[scale=\2]{\1}/' \
        -e 's/\\psfig\{figure=([^,]*),.*width=([#0-9.]*in).*\}/\\includegraphics[width=\2]{\1}/' \
        -e 's/\\psfig\{figure=([^,]*),.*height=([#0-9.]*in).*\}/\\includegraphics[height=\2]{\1}/' \
        -e 's/\\psfig\{figure=([^,]*)\}/\\includegraphics{\1}/'
    done

    for f in "doc/mtt.tex" "doc/tcad.tex" "doc/ug.tex"; do
      sed -i -E $f \
        -e 's/^\\documentstyle\[(.*)\]\{(.*)\}/\\documentclass[\1]{\2}\n\\usepackage{graphicx}\n\\usepackage{robinspace}/' \
        -e 's/\\setlength\{\\footheight\}\{.*\}/%/' \
        -e 's/\\setstretch\{.*\}/%/' \
    done
```
