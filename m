From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add pyodide
Date: Mon, 03 Mar 2025 16:14:25 +0000
Message-ID: <386756.rc1977795123@nixpkgs.nixlore.dev>
In-Reply-To: <386756.rc1977757358@nixpkgs.nixlore.dev>
References: <386756@nixpkgs.nixlore.dev> <386756.rc1977757358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386756#discussion_r1977795123
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -167,6 +181,7 @@ python312.pkgs.buildPythonApplication rec {
>        inherit (nixosTests) open-webui;
>      };
>      updateScript = ./update.sh;
> +    inherit frontend;

The update script needs access to the frontend derivation via `open-webui.frontend`. And it was also helpful when debugging, and make overlaying the result in my systems flake better too... But yeah let me know if there is a better way to get this into the update script.
