From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daed: add systemd service
Date: Fri, 20 Jun 2025 08:00:48 +0000
Message-ID: <417217.rc2158294253@nixpkgs.nixlore.dev>
In-Reply-To: <417217.rc2158256794@nixpkgs.nixlore.dev>
References: <417217@nixpkgs.nixlore.dev> <417217.rc2158256794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417217#discussion_r2158294253
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daed/package.nix b/pkgs/by-name/da/daed/package.nix
> @@ -95,6 +95,12 @@ buildGoModule rec {
>      runHook postBuild
>    '';
>  
> +  postInstall = ''
> +    install -Dm444 $src/install/daed.service -t $out/lib/systemd/system
> +    substituteInPlace $out/lib/systemd/system/daed.service \
> +      --replace /usr/bin $out/bin

Done.
