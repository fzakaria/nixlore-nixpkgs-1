From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Wed, 15 Jan 2025 14:46:08 +0000
Message-ID: <319150.rc1916785755@nixpkgs.nixlore.dev>
In-Reply-To: <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev> <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#discussion_r1916785755
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = lib.optionalString enableXdg ''
> +    substituteInPlace skyscraper.pro --replace-fail "#DEFINES+=XDG" "DEFINES+=XDG"
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/Skyscraper \
> +      --prefix PATH : ${lib.makeBinPath [ p7zip ]}
> +  '';

```suggestion
  preFixup = ''
    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ p7zip ]})
  '';
```
Since it gets double wrapped with Qt otherwise
