From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Mon, 24 Feb 2025 00:37:22 +0000
Message-ID: <377863.rc1966948503@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1966948503
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -23,12 +23,11 @@
>  browser:
>  
>  let
> +  isDarwin = stdenv.hostPlatform.isDarwin;
>    wrapper =
> -    { applicationName ? browser.binaryName or (lib.getName browser)
> +    { applicationName ? browser.binaryName or (lib.getName browser) # Note: this is actually *binary* name and is different from browser.passthru.applicationName, which is *app* name!

```suggestion
    { applicationName ? browser.binaryName or (lib.getName browser) # Note: this is actually *binary* name and is different from browser.applicationName, which is *app* name!
```
