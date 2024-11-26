From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 26 Nov 2024 17:45:11 +0000
Message-ID: <356831.rc1858989814@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.93b76d511e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1858989814
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/matlab/matlab.nix b/pkgs/applications/science/math/matlab/matlab.nix
> @@ -0,0 +1,161 @@
> [...]
> +    comment = "MATLAB is a programming and numeric computing platform for engineering and scientific applications.";
> +    desktopName = "MATLAB ${source.matlab.release}";
> +    categories = [
> +      "Development"
> +      "Math"
> +      "Science"
> +    ];
> +    icon = "${matlab}/bin/glnxa64/cef_resources/matlab_icon.png";

Please use an icon name (e.g. "matlab") and not a path, since otherwise it won't allow themes overriding icons. Install/link the icon to $out/share/pixmaps.
