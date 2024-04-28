From: "Hobr" <Hobr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Sun, 28 Apr 2024 04:15:58 +0000
Message-ID: <304476.rc1582010899@nixpkgs.nixlore.dev>
In-Reply-To: <304476.rc1582004108@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.rc1582004108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1582010899
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1578,9 +1578,8 @@ with pkgs;
>    aefs = callPackage ../tools/filesystems/aefs { };
>  
>    aegisub = callPackage ../by-name/ae/aegisub/package.nix ({
> -    boost = boost179;
> -    luajit = luajit.override { enable52Compat = true; };
> -    wxGTK = wxGTK32;
> +    ffmpeg = ffmpeg;
> +    wxGTK = wxGTK31;

> Is there any workaround with wxGTK32? wxGTK31 is deprecated since 2022.

The build log shows it's no matter with its version because it reports the same error in wx32 and wx31:) Because the error is related with wx31's source so I did it temporarily, When it could be built well in Mac OS I will update to wx32.

Now the build process is trapped in the last step: link, here is [build log in Mac OS action](https://github.com/Hobr/hobr_nur/actions/runs/8864633282/job/24340022031), the error report points out the Aegisub src's src_osx_scintilla_ime.mm which is related to [wxWidgets 3.1.7's window.mm](https://github.com/wxWidgets/wxWidgets/blob/v3.1.7/src/osx/cocoa/window.mm), hope ofborg could bring a good message.
