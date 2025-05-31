From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Sat, 31 May 2025 17:04:50 +0000
Message-ID: <412535.rc2118068878@nixpkgs.nixlore.dev>
In-Reply-To: <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev> <412535.patch.3f08a8c69177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#discussion_r2118068878
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/musicbox-webclient.nix b/pkgs/applications/audio/mopidy/musicbox-webclient.nix
> @@ -22,11 +22,11 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +  meta = {
>      description = "Mopidy frontend extension and web client with additional features for Pi MusicBox";
>      homepage = "https://github.com/pimusicbox/mopidy-musicbox-webclient";
>      changelog = "https://github.com/pimusicbox/mopidy-musicbox-webclient/blob/v${version}/CHANGELOG.rst";
> -    license = licenses.asl20;
> -    maintainers = [ ];
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ];

Do we need this?
