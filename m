From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Thu, 21 Mar 2024 08:06:25 +0000
Message-ID: <293326.rc1533396877@nixpkgs.nixlore.dev>
In-Reply-To: <293326.rc1533390428@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.rc1533390428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1533396877
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    makeWrapper "${dotnet-sdk_8}/bin/dotnet" $out/bin/technitium-dns-server \
> +      --add-flags "$out/share/${pname}-${version}/DnsServerApp.dll"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

You mean
~~~
sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
~~~
?
