From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Tue, 05 Mar 2024 11:48:17 +0000
Message-ID: <293326.rc1512690085@nixpkgs.nixlore.dev>
In-Reply-To: <293326.rc1512615163@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.rc1512615163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1512690085
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    makeWrapper "${dotnet-sdk_8}/bin/dotnet" $out/bin/technitium-dns-server \
> +      --add-flags "$out/share/${pname}-${version}/DnsServerApp.dll"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Authorative and Recursive DNS server for Privacy and Security";

Done. However, I didn't include the version because the anchor is the version without dots.
