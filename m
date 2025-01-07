From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Tue, 07 Jan 2025 14:33:39 +0000
Message-ID: <371217.rc1905544988@nixpkgs.nixlore.dev>
In-Reply-To: <371217.patch.87869ae96010@nixpkgs.nixlore.dev>
References: <371217@nixpkgs.nixlore.dev> <371217.patch.87869ae96010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371217#discussion_r1905544988
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-5H1eU0ymzsFUShpAEAebGM2eRhKqeZPCzW60W24WG64=";
> +  };
> +
> +  qmakeFlags = [ "src/veroroute.pro" ];
> +
> +  nativeBuildInputs = [
> +    qmake
> +    wrapQtAppsHook

Thanks for reviewing and for the suggestion. Could you elaborate on why this would be better, as I don't quite understand it. I think there is no straightforward reason for importing `qmake` and `wrapQtAppsHook` from different Qt versions, so it's probably better to use the `inherit` clause above, which imports both from the same Qt version. The older way to do this was to use `libsForQt5.callPackage`, but this would require an entry in `pkgs/top-level/all-packages.nix`, which is to be avoided. The `inherit` clause I used is as near to the old way as I could get without needing to touch another file.
