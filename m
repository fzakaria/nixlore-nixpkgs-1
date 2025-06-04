From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Wed, 04 Jun 2025 15:42:47 +0000
Message-ID: <303209.rc2126919390@nixpkgs.nixlore.dev>
In-Reply-To: <303209.rc1825931253@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.rc1825931253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r2126919390
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/tests.nix b/pkgs/by-name/te/terminusdb/tests.nix
> @@ -0,0 +1,57 @@
> [...]
> +    find . -type f -iname "*.js" -exec sed -i 's|./terminusdb.sh|terminusdb|g' {} \;
> +    # Read git hash from the COMMIT file made during package derivation
> +    sed -i "s|\
> +    const { stdout: result } = await exec('git rev-parse --verify HEAD')|\
> +    const result = await fs.readFile('${terminusdb.src}/COMMIT', 'utf8')|\
> +    " lib/info.js
> +    # Remove the unused `exec` variable for ESLint
> +    sed -i "/const exec = require('util').promisify(require('child_process').exec)/d" lib/info.js

New version doesn't run `eslint`
