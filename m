From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 10:47:36 +0000
Message-ID: <406725.rc2086516244@nixpkgs.nixlore.dev>
In-Reply-To: <406725.r2836227071@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.r2836227071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2086516244
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      dpkg
> +      autoPatchelfHook
> +    ];
> +    buildInputs =
> +      [ libxml2 ]
> +      ++ (with pkgs; [

dependencies should be passed via the function definition at the top of the file, not with `pkgs.`
