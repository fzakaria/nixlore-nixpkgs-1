From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashes: init at 1.1.0
Date: Sun, 20 Oct 2024 10:54:33 +0000
Message-ID: <346630.rc1807772065@nixpkgs.nixlore.dev>
In-Reply-To: <346630.patch.52942d8d48eb@nixpkgs.nixlore.dev>
References: <346630@nixpkgs.nixlore.dev> <346630.patch.52942d8d48eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346630#discussion_r1807772065
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hashes/package.nix b/pkgs/by-name/ha/hashes/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    adwaita-icon-theme
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    name-that-hash
> +    pygobject3
> +  ];
> +

```suggestion
  dontWrapGApps = true;

  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';
```
