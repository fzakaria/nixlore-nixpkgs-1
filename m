From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Fri, 11 Dec 2026 21:25:45 +0000
Message-ID: <582335.rc4894133934@nixpkgs.nixlore.dev>
In-Reply-To: <582335.rc4889759570@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.rc4889759570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4894133934
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Applied in e65cffc5391b, thanks.
