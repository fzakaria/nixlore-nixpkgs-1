From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Tue, 17 Feb 2026 13:11:53 +0000
Message-ID: <424406.rc2816972914@nixpkgs.nixlore.dev>
In-Reply-To: <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.patch.8e36f8927447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r2816972914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    ''
> +    # Generate tailwind
> +    + ''
> +      pushd ./server/web/frontend
> +      mkdir -p ../static/css
> +      ${lib.getExe tailwindcss_4} -i ./css/input.css -o ../static/css/style.min.css --minify
> +      ${lib.getExe tailwindcss_4} -i ./css/input.css -o ../static/css/style.css
> +      ${lib.getExe uglify-js} -c < ../static/js/foks.js > ../static/js/foks.min.js

```suggestion
      tailwindcss -i ./css/input.css -o ../static/css/style.min.css --minify
      tailwindcss -i ./css/input.css -o ../static/css/style.css
      uglify-js -c < ../static/js/foks.js > ../static/js/foks.min.js
```
same as above
