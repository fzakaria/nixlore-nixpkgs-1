From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardinfo2: init at 2.2.4
Date: Mon, 11 Nov 2024 07:11:27 +0000
Message-ID: <330051.rc1836052366@nixpkgs.nixlore.dev>
In-Reply-To: <330051.rc1835533735@nixpkgs.nixlore.dev>
References: <330051@nixpkgs.nixlore.dev> <330051.rc1835533735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330051#discussion_r1836052366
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

Add:
```
  preFixup = ''
    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
  '';
  dontWrapQtApps = true;
```
Then only the other wrapper will run, but it should pick up the args of the Qt wrapper too.
