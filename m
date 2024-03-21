From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Thu, 21 Mar 2024 08:06:29 +0000
Message-ID: <293326.rc1533396983@nixpkgs.nixlore.dev>
In-Reply-To: <293326.rc1533390019@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.rc1533390019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1533396983
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/${pname}-${version}}
> +    cp -r * $out/share/${pname}-${version}/.
> +    rm $out/share/${pname}-${version}/start.{sh,bat}
> +    rm $out/share/${pname}-${version}/DnsServerApp.exe
> +    rm $out/share/${pname}-${version}/env-vars
> +    rm $out/share/${pname}-${version}/systemd.service

You probably want to install the upstream service file to `$out/lib/systemd/system` if it works properly, so users can just add this package to `systemd.packages` and get the unit.
