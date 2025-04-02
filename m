From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.simple-mpv-webui: remove broken symlink; nixosTests.mpv: migrate to runTest
Date: Wed, 02 Apr 2025 19:46:32 +0000
Message-ID: <395517.rc2025484090@nixpkgs.nixlore.dev>
In-Reply-To: <395517.patch.c241eb319fd4@nixpkgs.nixlore.dev>
References: <395517@nixpkgs.nixlore.dev> <395517.patch.c241eb319fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395517#discussion_r2025484090
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix b/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix
> @@ -20,6 +20,10 @@ buildLua rec {
>    };
>    passthru.updateScript = gitUpdater { rev-prefix = "v"; };
>  
> +  postInstall = ''
> +    rm -rf $out/share/mpv/scripts/webui/setup.cfg

Nit: perhaps kill that `-r`?
