From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Fri, 11 Oct 2024 01:01:08 +0000
Message-ID: <342877.rc1796283840@nixpkgs.nixlore.dev>
In-Reply-To: <342877.patch.0f9bf0515e65@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.patch.0f9bf0515e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1796283840
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +    hash = "sha256-Y0YYPlfCkXW+ONmXZ/C/jV/VEkagXzt3qHhN5zjxBUw=";
> +  };
> +
> +  patches = [ ./deps.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace src/api/plugin.{h,cpp} \
> +        --replace-fail 'Vec_PluginMetadata' 'Vec<::PluginMetadata>'

Again, this patch could benefit from a brief comment
