From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 15:46:18 +0000
Message-ID: <409140.rc2104874128@nixpkgs.nixlore.dev>
In-Reply-To: <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2104874128
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdt-client/package.nix b/pkgs/by-name/rd/rdt-client/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  executables = [ "RdtClient.Web" ];
> +
> +  # This patch allows us to override the appsettings.json with environment variables or command line args
> +  patches = [ ./allow-easier-config.diff ];
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/${pname}/wwwroot
> +    cp -r ${frontend}/dist/browser/* $out/lib/${pname}/wwwroot/

referencing pname is bad practice
