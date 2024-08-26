From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Mon, 26 Aug 2024 09:47:30 +0000
Message-ID: <327982.c2309802506@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2309802506
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Eveeifyeve These are the patches, but these were very much hacky just to move forward, and most likely won't be relevant in the final derivation.
> 
> pkgs/by-name/ze/zen-browser/dist_commands_download_firefox.js.patch
> 
> ```nix
> --- node_modules/@zen-browser/surfer/dist/commands/download/firefox.js	2024-08-22 02:42:02
> +++ dist_commands_download_firefox.js	2024-08-22 03:50:55
> @@ -43,14 +43,6 @@
>      //
>      // If BSD tar adds --transform support in the future, we can use that
>      // instead
> -    if (process.platform == 'darwin') {
> -        // GNU Tar doesn't come preinstalled on any MacOS machines, so we need to
> -        // check for it and ask for the user to install it if necessary
> -        if (!(0, command_exists_1.commandExistsSync)('gtar')) {
> -            throw new Error(`GNU Tar is required to extract Firefox's source on MacOS. Please install it using the command |brew install gnu-tar| and try again`);
> -        }
> -        tarExec = 'gtar';
> -    }
>      log_1.log.info(`Unpacking ${(0, node_path_1.resolve)(constants_1.MELON_TMP_DIR, name)} to ${constants_1.ENGINE_DIR}`);
>      if (process.platform === 'win32') {
>          log_1.log.info('Unpacking Firefox source on Windows (7z)');
> ```
> 
> pkgs/by-name/ze/zen-browser/changes.patch
> 
> ```nix
> diff --git a/package-lock.json b/package-lock.json
> index b26661e..63bf445 100644
> --- a/package-lock.json
> +++ b/package-lock.json
> @@ -9,7 +9,7 @@
>        "version": "1.0.0",
>        "license": "ISC",
>        "dependencies": {
> -        "@zen-browser/surfer": "^1.2.9"
> +        "@zen-browser/surfer": "^1.2.14"
>        }
>      },
>      "node_modules/@oozcitak/dom": {
> @@ -264,9 +264,9 @@
>        "integrity": "sha512-w+tIMs3rq2afQdsPJlODhoUEKzFP1ayaoyl1CcnwtIlsVe7K7bA1NGm4s3PraqTLlXnbIN84zuBlxBWo1u9BLw=="
>      },
>      "node_modules/@zen-browser/surfer": {
> -      "version": "1.2.9",
> -      "resolved": "https://registry.npmjs.org/@zen-browser/surfer/-/surfer-1.2.9.tgz",
> -      "integrity": "sha512-XDEG80YOiQd0kl0PX0WzdYDwdOJ5hhrU0bcohBeK68my3nOXTIiuM26FXh3/2+feNzr/Of7Y6Qfmmdf0YCAvgw==",
> +      "version": "1.2.14",
> +      "resolved": "https://registry.npmjs.org/@zen-browser/surfer/-/surfer-1.2.14.tgz",
> +      "integrity": "sha512-v83Iig29BUsVlMfMDER+y99DMDf2lD9IXnXuWAfLEE02AAYugYpTYu1tZ5aUffpLjZqCj46GUH8xdSUmUZQxzA==",
>        "dependencies": {
>          "@resvg/resvg-js": "^1.4.0",
>          "async-icns": "^1.0.2",
> @@ -2097,9 +2097,9 @@
>        "integrity": "sha512-w+tIMs3rq2afQdsPJlODhoUEKzFP1ayaoyl1CcnwtIlsVe7K7bA1NGm4s3PraqTLlXnbIN84zuBlxBWo1u9BLw=="
>      },
>      "@zen-browser/surfer": {
> -      "version": "1.2.9",
> -      "resolved": "https://registry.npmjs.org/@zen-browser/surfer/-/surfer-1.2.9.tgz",
> -      "integrity": "sha512-XDEG80YOiQd0kl0PX0WzdYDwdOJ5hhrU0bcohBeK68my3nOXTIiuM26FXh3/2+feNzr/Of7Y6Qfmmdf0YCAvgw==",
> +      "version": "1.2.14",
> +      "resolved": "https://registry.npmjs.org/@zen-browser/surfer/-/surfer-1.2.14.tgz",
> +      "integrity": "sha512-v83Iig29BUsVlMfMDER+y99DMDf2lD9IXnXuWAfLEE02AAYugYpTYu1tZ5aUffpLjZqCj46GUH8xdSUmUZQxzA==",
>        "requires": {
>          "@resvg/resvg-js": "^1.4.0",
>          "async-icns": "^1.0.2",
> ```
> 
> pkgs/by-name/ze/zen-browser/dist_utils_version.js.patch
> 
> ```nix
> --- node_modules/@zen-browser/surfer/dist/utils/version.js	2024-08-22 02:42:02
> +++ dist_utils_version.js	2024-08-22 02:44:55
> @@ -17,10 +17,28 @@
>    "${config_1.SupportedProducts.FirefoxESR}": "FIREFOX_ESR",
>    "${config_1.SupportedProducts.FirefoxNightly}": "FIREFOX_NIGHTLY"
>  }`);
> +const staticData = {
> +    "FIREFOX_AURORA": "",
> +    "FIREFOX_DEVEDITION": "130.0b8",
> +    "FIREFOX_ESR": "115.14.0esr",
> +    "FIREFOX_ESR_NEXT": "128.1.0esr",
> +    "FIREFOX_NIGHTLY": "131.0a1",
> +    "LAST_MERGE_DATE": "2024-08-05",
> +    "LAST_RELEASE_DATE": "2024-08-06",
> +    "LAST_SOFTFREEZE_DATE": "2024-08-01",
> +    "LAST_STRINGFREEZE_DATE": "2024-08-02",
> +    "LATEST_FIREFOX_DEVEL_VERSION": "130.0b8",
> +    "LATEST_FIREFOX_OLDER_VERSION": "3.6.28",
> +    "LATEST_FIREFOX_RELEASED_DEVEL_VERSION": "130.0b8",
> +    "LATEST_FIREFOX_VERSION": "129.0.2",
> +    "NEXT_MERGE_DATE": "2024-09-02",
> +    "NEXT_RELEASE_DATE": "2024-09-03",
> +    "NEXT_SOFTFREEZE_DATE": "2024-08-29",
> +    "NEXT_STRINGFREEZE_DATE": "2024-08-30"
> +};
>  const getLatestFF = async (product = config_1.SupportedProducts.Firefox) => {
>      try {
> -        const { data } = await axios_1.default.get('https://product-details.mozilla.org/1.0/firefox_versions.json');
> -        return data[firefoxTargets[product]];
> +        return staticData[firefoxTargets[product]];
>      }
>      catch (error) {
>          log_1.log.warning('Failed to get latest firefox version with error:');
> ```

Well I just wanted to make sure if there is any use in the final derivation.
