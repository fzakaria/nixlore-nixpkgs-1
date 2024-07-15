From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Mon, 15 Jul 2024 11:00:13 +0000
Message-ID: <302759.rc1677649101@nixpkgs.nixlore.dev>
In-Reply-To: <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev> <302759.patch.4519015fd06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#discussion_r1677649101
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -1,35 +1,54 @@
> [...]
> +
> +trap 'rm -rf "$temp_dir"' EXIT
> +
>  
> -replace_sha() {
> -  sed -i "s|$1 = \".\{44,52\}\"|$1 = \"$2\"|" "$driver_file"
> +# Function to download `package-lock.json` for a given source path and update hash
> +update_hash() {

```suggestion
update_npm_hash() {
```

or something like this? Just to show that it's about npm/nodejs packages here, we are in ./pkgs/development/python-modules here.
