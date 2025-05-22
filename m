From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Thu, 22 May 2025 03:15:01 +0000
Message-ID: <409140.rc2101537884@nixpkgs.nixlore.dev>
In-Reply-To: <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2101537884
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdt-client/package.nix b/pkgs/by-name/rd/rdt-client/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  makeWrapperArgs = [ "--set DOTNET_CONTENTROOT ${placeholder "out"}/lib/${pname}" ];
> +
> +  passthru.tests = {
> +    smoke-test = nixosTests.rdt-client;
> +  };
> +
> +  meta = with lib; {

with lib is bad practice
