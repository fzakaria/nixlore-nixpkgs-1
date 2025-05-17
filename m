From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Sat, 17 May 2025 23:07:13 +0000
Message-ID: <406611.rc2094235912@nixpkgs.nixlore.dev>
In-Reply-To: <406611.r2848442439@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.r2848442439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2094235912
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall-udev-rules/package.nix b/pkgs/by-name/he/heimdall-udev-rules/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +      (builtins.removeAttrs heimdall.meta [
> +        "broken"
> +        "mainProgram"
> +      ])
> +      // {
> +        description = "udev rules for download mode on Samsung mobile devices";
> +        platforms = lib.platforms.linux;
> +      };

Is there any preference on whether udev rules should be packaged as a completely separate package or whether the package should just have an `udev` output? Making a search within nixpkgs seems to show a wild mix of `.udev` outputs, separate `-udev-rules` packages, and just leaving them in the full package.
