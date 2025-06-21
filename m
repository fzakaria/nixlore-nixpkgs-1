From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: init at 1.2.0
Date: Sat, 21 Jun 2025 10:08:59 +0000
Message-ID: <414976.rc2159996455@nixpkgs.nixlore.dev>
In-Reply-To: <414976.rc2159992568@nixpkgs.nixlore.dev>
References: <414976@nixpkgs.nixlore.dev> <414976.rc2159992568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414976#discussion_r2159996455
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    npx drizzle-kit generate --dialect sqlite --schema ./server/db/schemas/ --out init
> +    npm run build
> +    runHook postBuild
> +  '';
> +
> +  postBuild = ''
> +    # Add a shebang to the server js file, then patch the shebang to use a nixpkgs nodejs binary.
> +    sed -i '1s|^|#!/usr/bin/env node\n|' .next/standalone/server.js

turns out we don't even need it anymore, service calls node on the server.js so this block can be removed
