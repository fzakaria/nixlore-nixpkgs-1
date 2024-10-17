From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxedid: init at 0.0.33
Date: Thu, 17 Oct 2024 11:39:49 +0000
Message-ID: <345711.rc1804609386@nixpkgs.nixlore.dev>
In-Reply-To: <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
References: <345711@nixpkgs.nixlore.dev> <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345711#discussion_r1804609386
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxedid/package.nix b/pkgs/by-name/wx/wxedid/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    wxGTK32
> +  ];
> +  buildInputs = [ gsettings-desktop-schemas ];
> +  patchPhase = ''
> +    patchShebangs --build src
> +  '';

```suggestion
  prePatch = ''
    patchShebangs --build src
  '';
```
