From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Sat, 24 Feb 2024 11:50:10 +0000
Message-ID: <288992.rc1501416526@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1501344709@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1501344709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1501416526
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    wrapProgram $out/bin/stereo_tool_gui_jack --prefix PATH : ${lib.makeBinPath [ libsForQt5.kdialog ]}
> +    install -Dm755 cmd $out/bin/stereo_tool_cmd
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    cp stereo-tool-icon.png $out/share/icons/hicolor/48x48/apps/stereo-tool-icon.png
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

But you want `mainProgram = "stereo_tool_gui";` since it is the name of the corresponding binary.
