From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: init at 2.2.4
Date: Sat, 09 Nov 2024 21:54:13 +0000
Message-ID: <330051.rc1835533735@nixpkgs.nixlore.dev>
In-Reply-To: <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
References: <330051@nixpkgs.nixlore.dev> <330051.patch.ddd7c5409948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330051#discussion_r1835533735
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    hash = "sha256-r29+r3KWvbdlzP3zVa/AcKT3WavanJvMtQmRDUMDVkU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    wrapGAppsHook4
> +    libsForQt5.wrapQtAppsHook

It will be double wrapped if you just include both. Do `makeWrapperArgs+=("''${qtWrapperArgs[@]}")` and disable the qt wrapper
