From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] axis2: remove legacy builder.sh, make deterministic
Date: Mon, 15 Jul 2024 21:49:35 +0000
Message-ID: <294597.rc1678434476@nixpkgs.nixlore.dev>
In-Reply-To: <294597.rc1678340832@nixpkgs.nixlore.dev>
References: <294597@nixpkgs.nixlore.dev> <294597.rc1678340832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294597#discussion_r1678434476
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/tomcat/axis2/default.nix b/pkgs/servers/http/tomcat/axis2/default.nix
> @@ -1,25 +1,51 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 dist/axis2.war -t $out/webapps
> +    unzip $out/webapps/axis2.war -d $out/webapps/axis2
> +
> +    runHook postInstall
> +  '';

Thanks
