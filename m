From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimRequireCheckHook: Fix dependency list
Date: Mon, 16 Sep 2024 09:34:47 +0000
Message-ID: <342240.rc1760823200@nixpkgs.nixlore.dev>
In-Reply-To: <342240.patch.b8581496dfb6@nixpkgs.nixlore.dev>
References: <342240@nixpkgs.nixlore.dev> <342240.patch.b8581496dfb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342240#discussion_r1760823200
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -10,7 +10,7 @@ neovimRequireCheckHook () {
>  		# editorconfig-checker-disable
>          export HOME="$TMPDIR"
>          @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
> -            --cmd "set rtp+=$out,${dependencies/ /,}" \

question: I'm unfamiliar with this syntax. Is it syntactic sugar for `builtins.concatStringsSep`?
If so, can we use `lib.concatStringsSep` instead?
