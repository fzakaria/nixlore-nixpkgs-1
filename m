From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onyx: init at 20240928
Date: Tue, 11 Feb 2025 06:25:17 +0000
Message-ID: <376871.rc1950287448@nixpkgs.nixlore.dev>
In-Reply-To: <376871.rc1948537535@nixpkgs.nixlore.dev>
References: <376871@nixpkgs.nixlore.dev> <376871.rc1948537535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376871#discussion_r1950287448
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onyx/package.nix b/pkgs/by-name/on/onyx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Convert songs between Clone Hero, Rock Band, and Guitar Hero";
> +    homepage = "https://github.com/mtolly/onyx";
> +    license = licenses.gpl3Only;

Shit.

I presumed the appimage was just the binary, but you inspired me to go spelunking through the /nix/store to be sure, and I found songs are being packaged in there.  

I'll open an issue on that repo.
