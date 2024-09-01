From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: Added the option to load OpenFX plugins
Date: Sun, 01 Sep 2024 14:51:52 +0000
Message-ID: <338464.rc1740131634@nixpkgs.nixlore.dev>
In-Reply-To: <338464.rc1739968151@nixpkgs.nixlore.dev>
References: <338464@nixpkgs.nixlore.dev> <338464.rc1739968151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338464#discussion_r1740131634
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -250,6 +251,7 @@ buildFHSEnv {
>      export QT_XKB_CONFIG_ROOT="${xkeyboard_config}/share/X11/xkb"
>      export QT_PLUGIN_PATH="${davinci}/libs/plugins:$QT_PLUGIN_PATH"
>      export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/usr/lib:/usr/lib32:${davinci}/libs
> +    export OFX_PLUGIN_PATH=${lib.concatStringsSep ":" ofxPlugins}

Fair suggestion, although I do not know where which trailing/leading `:` you are afraid of, as `concatStringsSep` should only put them in as a separator and store paths do not contain `:`.
