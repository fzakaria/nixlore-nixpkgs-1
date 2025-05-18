From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ps-remote-play: init at 8.0.0
Date: Sun, 18 May 2025 15:55:48 +0000
Message-ID: <408206.rc2094564216@nixpkgs.nixlore.dev>
In-Reply-To: <408206.patch.998d320b7ab2@nixpkgs.nixlore.dev>
References: <408206@nixpkgs.nixlore.dev> <408206.patch.998d320b7ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408206#discussion_r2094564216
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps-remote-play/package.nix b/pkgs/by-name/ps/ps-remote-play/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  versionCheckProgram = writeShellScript "version-check" ''
> +    ${xcbuild}/bin/PlistBuddy -c "Print :CFBundleShortVersionString" "$1"
> +  '';
> +  versionCheckProgramArg = [
> +    "${placeholder "out"}/Applications/RemotePlay.app/Contents/Info.plist"
> +  ];
> +  doInstallCheck = true;
> +  meta = with lib; {

remove with lib; as it increases eval times, please
