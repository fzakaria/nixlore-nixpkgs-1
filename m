From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 17:19:49 +0000
Message-ID: <383387.rc1964046100@nixpkgs.nixlore.dev>
In-Reply-To: <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev> <383387.patch.21862634ccc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#discussion_r1964046100
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -155,6 +156,7 @@ goBuild {
>      [
>        cmake
>        gitMinimal
> +      autoPatchelfHook

Is this really needed?

If yes, then please let's move it to the end with a conditional:

``` nix
++ lib.optionals (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
```
