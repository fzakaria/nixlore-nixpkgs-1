From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.withPackages: replace postBuild with install-tl like script
Date: Wed, 27 Mar 2024 21:34:24 +0000
Message-ID: <294826.rc1542075576@nixpkgs.nixlore.dev>
In-Reply-To: <294826.rc1536681631@nixpkgs.nixlore.dev>
References: <294826@nixpkgs.nixlore.dev> <294826.rc1536681631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294826#discussion_r1542075576
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh b/pkgs/tools/typesetting/tex/texlive/build-tex-env.sh
> @@ -0,0 +1,327 @@
> [...]
> +TEXMFROOT="$texmfroot"
> +TEXMFDIST="$texmfdist"
> +export PATH="$out/bin:$PATH"
> +TEXMFSYSCONFIG="$out/share/texmf-config"
> +TEXMFSYSVAR="$out/share/texmf-var"
> +export TEXMFCNF="$TEXMFSYSCONFIG/web2c"
> +
> +do_postinst_stuff

This made me think that we could use `mkDerivation` directly, and group those functions under traditional phases (configure for `fmtutil.cnf`, build for the formats, install or fixup for the wrappers). We could then switch to the `finalAttrs: prevAttrs: ...` pattern and drop `.overrideTeXConfig`.

Something for 24.11, maybe. I'd rather make sure the current refactor really works, do other minor things (I have tlcontrib ready!), then start experimenting with the 'overrideable texlive' idea right after 24.05.
