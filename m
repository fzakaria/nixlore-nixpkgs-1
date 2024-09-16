From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Mon, 16 Sep 2024 05:33:21 +0000
Message-ID: <339921.rc1760552656@nixpkgs.nixlore.dev>
In-Reply-To: <339921.rc1760552335@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.rc1760552335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760552656
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -10,7 +10,7 @@ neovimRequireCheckHook () {
>  		# editorconfig-checker-disable
>          export HOME="$TMPDIR"
>          @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
> -            --cmd "set rtp+=$out,${dependencies/ /,}" \
> +            --cmd "set rtp+=$out,${dependencies// /,}" \

Also, I am afraid that it will need to target staging as the number of rebuilds is significant.
