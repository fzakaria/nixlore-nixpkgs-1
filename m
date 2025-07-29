From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 29 Jul 2025 21:13:54 +0000
Message-ID: <406725.rc2241032218@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182365400@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182365400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2241032218
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +let
> +  patchedPkgs =
> +    let
> +      baseURL = "https://github.com/Tunnelblick/Tunnelblick/raw/master/third_party/sources/openvpn";
> +    in
> +    appendOverlays [
> +      (final: prev: {
> +        # Nordvpn uses a patched openvpn in order to perform xor obfuscation

Since we can pull the patches from a repository that is the known source for it and that is unlikely to disappear I would suggest pulling the patches from it. It saves a few KB in the nixpkgs repository and it makes the origin clear. 

Also, given we have a patch series to maintain you can probably pull the whole tunnelblick repository from their stable tag like [v8.0](https://github.com/Tunnelblick/Tunnelblick/releases/tag/v8.0) and retrieve the patches from there. This way we do not have to get each patch individually and it is reasonably easy to get the latest version from a point in time where they have tested it. It is also make things easier to write an automated update script.
