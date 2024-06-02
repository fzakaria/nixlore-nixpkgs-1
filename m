From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Sun, 02 Jun 2024 10:37:46 +0000
Message-ID: <316248.rc1623380013@nixpkgs.nixlore.dev>
In-Reply-To: <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev> <316248.patch.1860d7862be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#discussion_r1623380013
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +      black
> +      # langfuse
> +      youtube-transcript-api
> +      pytube
> +    ]
> +  );
> +in
> +writeShellApplication {

Instead of that, please use the PEP517 build process with `buildPythonApplication` and the `hatchling` build backend as seen here:

https://github.com/open-webui/open-webui/blob/72354e06a759075024d6be6bc6a8e717ec29d823/pyproject.toml#L85-L87
