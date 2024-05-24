From: "kilimnik" <kilimnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-call: init at 0.5.16; lk-jwt-service: init at main
Date: Fri, 24 May 2024 10:34:59 +0000
Message-ID: <300966.rc1613262380@nixpkgs.nixlore.dev>
In-Reply-To: <300966.rc1611829156@nixpkgs.nixlore.dev>
References: <300966@nixpkgs.nixlore.dev> <300966.rc1611829156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300966#discussion_r1613262380
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  packageJSON = ./package.json;
> +
> +  prePatch = ''
> +    patch -i ${./name.patch}
> +  '';
> +
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";

I'm not sure, though this is what the documentation recommends doing https://github.com/NixOS/nixpkgs/blob/1461dbbee35356d6aea102da072df380b0a5749c/doc/languages-frameworks/javascript.section.md?plain=1#L324
