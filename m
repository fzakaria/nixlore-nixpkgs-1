From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiddler-everywhere: init at 6.1.0
Date: Tue, 18 Feb 2025 01:39:21 +0000
Message-ID: <382983.rc1958939840@nixpkgs.nixlore.dev>
In-Reply-To: <382983@nixpkgs.nixlore.dev>
References: <382983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382983#discussion_r1958939840
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fiddler/package.nix b/pkgs/by-name/fi/fiddler/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace "$out/share/applications/${pname}.desktop" --replace 'Exec=AppRun' 'Exec=fiddler'
> +    cp -r "${src}/usr/share/icons" "$out/share"
> +  '';
> +
> +  meta = {
> +    description = "The free web debugging proxy by Telerik";
> +    homepage = "https://www.telerik.com/fiddler";
> +    license = lib.licenses.fiddler;

I saw that for another [AppImage package (`lens`)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/le/lens/package.nix) there was a custom license for it. If it's not a requirement, I can remove that commit.

There's also multiple architectures but for now I will just leave it at `x86_64-linux` unless there's more demand for this package. Which I wouldn't think so given this has been around for a several years.
