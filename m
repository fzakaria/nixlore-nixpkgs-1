From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Fri, 02 Aug 2024 03:16:36 +0000
Message-ID: <331524.rc1701145744@nixpkgs.nixlore.dev>
In-Reply-To: <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1701145744
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefly-iii-data-importer.nix b/nixos/tests/firefly-iii-data-importer.nix
> @@ -0,0 +1,26 @@
> [...]
> +      };
> +    };
> +
> +    testScript = ''
> +      start_all()
> +      server.wait_for_unit("firefly-iii-data-importer.service")
> +      server.wait_for_open_port(9001)
> +      server.succeed("curl --fail http://localhost:9001")

You should grep for something in the response which you know will come from the webpage you're expecting. Like "Data Importer" or "Firefly-iii".
