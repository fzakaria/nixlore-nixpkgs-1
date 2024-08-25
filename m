From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [24.05] electron_31: init at 31.4.0, electron: bump default version to v31, element-desktop: use electron_31
Date: Sun, 25 Aug 2024 19:45:32 +0000
Message-ID: <336018.rc1730419537@nixpkgs.nixlore.dev>
In-Reply-To: <336018.rc1722989806@nixpkgs.nixlore.dev>
References: <336018@nixpkgs.nixlore.dev> <336018.rc1722989806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336018#discussion_r1730419537
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17977,8 +17978,9 @@ with pkgs;
>    electron_28 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_28 then electron-source.electron_28 else electron_28-bin;
>    electron_29 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_29 then electron-source.electron_29 else electron_29-bin;
>    electron_30 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_30 then electron-source.electron_30 else electron_30-bin;
> -  electron = electron_29;
> -  electron-bin = electron_29-bin;
> +  electron_31 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_31 then electron-source.electron_31 else electron_31-bin;
> +  electron = electron_31;
> +  electron-bin = electron_31-bin;

We should not waste limited Hydra cycles building a long tail of broken and insecure software; we should be removing more of it instead. We have a special list of exemptions for insecure software that Hydra can build if necessary, but the correct thing to do is to move packages off this EOL version so that users are safe, as is happening in various PRs now.

Anyway this policy discussion is completely off‐topic for this pull request.
