From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Thu, 02 Nov 2023 02:20:01 +0000
Message-ID: <264729.rc1379510660@nixpkgs.nixlore.dev>
In-Reply-To: <264729.rc1378534611@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.rc1378534611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1379510660
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dotbot/default.nix b/pkgs/development/python-modules/dotbot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "anishathalye";
> +    repo = "dotbot";
> +    rev = "v${version}";
> +    sha256 = "sha256-Gy+LVGG/BAqXoM6GDuKBkGKxxAkmoYtBRA33y/ihdRE=";
> +  };
> +
> +  preCheck = ''
> +    patchShebangs bin/dotbot

The tests fail with that change.

Reading the tests it looks like it doesn't resolve the binary using the PATH, instead it executes that file directly (`./bin/dotbot`)
