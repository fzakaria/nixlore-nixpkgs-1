From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam: init at 0.10
Date: Mon, 19 May 2025 13:35:23 +0000
Message-ID: <408187.rc2095731680@nixpkgs.nixlore.dev>
In-Reply-To: <408187.patch.65888ccba939@nixpkgs.nixlore.dev>
References: <408187@nixpkgs.nixlore.dev> <408187.patch.65888ccba939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408187#discussion_r2095731680
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    # copy notifcheck service
> +    mkdir -p $out/lib/systemd/system/
> +    cp -v systemd/user/geteduroam/* $out/lib/systemd/system/
> +    substituteInPlace $out/lib/systemd/system/geteduroam-notifs.service \
> +      --replace-fail \
> +        "ExecStart=/usr/bin/geteduroam-notifcheck" \
> +        "ExecStart=$out/bin/geteduroam-notifcheck"

There are desktop file and icons in https://github.com/geteduroam/linux-app/tree/main/cmd/geteduroam-gui/resources/share which are not installed
