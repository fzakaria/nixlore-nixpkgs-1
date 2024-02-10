From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 10 Feb 2024 16:29:53 +0000
Message-ID: <287565.rc1485190879@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.712a04c693f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1485190879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pingvin-share/frontend.nix b/pkgs/servers/pingvin-share/frontend.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  postPatch = ''
> +    cp ${./frontend-package-lock.json} package-lock.json
> +
> +    # This fixes the issue https://github.com/stonith404/pingvin-share/issues/362.
> +    ${lib.getExe gnused} -i -e "24s,.*,    const apiUrl = process.env.API_URL || \"http://localhost:8080\";," src/middleware.ts
> +    ${lib.getExe gnused} -i -e "25s,.*,    const config = await (await fetch(\`$\{apiUrl\}/api/configs\`)).json();," src/middleware.ts
> +    ${lib.getExe gnused} -i -e "26s,.*,," src/middleware.ts

sed should be part of the stdenv, so we don't need to use an absolute path here
