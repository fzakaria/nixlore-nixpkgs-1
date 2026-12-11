From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Fri, 11 Dec 2026 15:22:23 +0000
Message-ID: <582335.rc4889759570@nixpkgs.nixlore.dev>
In-Reply-To: <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.patch.e65cffc5391b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4889759570
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152223.LLtIUvLKppMOrxMp7ZSLH5ET6fUCRyLA0plpuNKX1P8@z>

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -1,12 +1,19 @@
> [...]
>    enableAzureDevOps ? false,
>    azure-cli,
>    azure-cli-extensions,
> +  enableBrowser ? lib.elem stdenv.hostPlatform.system [
> +    "x86_64-linux"
> +    "aarch64-linux"
> +  ],
> +  browser ? chromium,

Since `browser = null` already disables the browser and its test, `enableBrowser` feels redundant (and leaves the awkward `enableBrowser = true` + `browser = null` state). I see the file uses `enable*` flags for other tools, so feel free to keep it if you want consistency there—otherwise folding the platform check into `browser`'s default keeps the same laziness on Darwin with a single knob:
```suggestion
  browser ?
    if
      lib.elem stdenv.hostPlatform.system [
        "x86_64-linux"
        "aarch64-linux"
      ]
    then
      chromium
    else
      null,
```
