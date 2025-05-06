From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] odoo, odoo16, 17: unbreak and update; odoo15: drop
Date: Tue, 06 May 2025 08:43:38 +0000
Message-ID: <404582.rc2075008636@nixpkgs.nixlore.dev>
In-Reply-To: <404582.patch.94edfb41faf8@nixpkgs.nixlore.dev>
References: <404582@nixpkgs.nixlore.dev> <404582.patch.94edfb41faf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404582#discussion_r2075008636
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odoo16/package.nix b/pkgs/by-name/od/odoo16/package.nix
> @@ -24,9 +24,11 @@ python.pkgs.buildPythonApplication rec {
>    src = fetchzip {
>      url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.zip";
>      name = "odoo-${version}";
> -    hash = "sha256-ICe5UOy+Ga81fE66SnIhRz3+JEEbGfoz7ag53mkG4UM="; # odoo
> +    hash = "sha256-dBqRZ3cf4/udP9hm+u9zhuUCkH176uG2NPAy5sujyNc="; # odoo
>    };
>  
> +  patches = [ ./fix-test.patch ];

18.0 patch doesn't cleanly apply to 16.0, we need python311 (for fixing sphinx error) thus we need it.
