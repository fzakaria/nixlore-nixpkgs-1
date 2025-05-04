From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: restore darwin support
Date: Sun, 04 May 2025 09:15:45 +0000
Message-ID: <403993.rc2072564569@nixpkgs.nixlore.dev>
In-Reply-To: <403993.patch.a9ebf4d4cd6e@nixpkgs.nixlore.dev>
References: <403993@nixpkgs.nixlore.dev> <403993.patch.a9ebf4d4cd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403993#discussion_r2072564569
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -6,19 +6,49 @@
> [...]
> -    dontUnpack = true;
> +  unpacked = stdenv.mkDerivation (finalAttrs: {
> +    pname = "zoom";
> +    version = versions.${system} or throwSystem;
> +
> +    src = srcs.${system} or throwSystem;
> +
> +    dontUnpack = lib.optionals stdenv.hostPlatform.isLinux true;

```suggestion
    dontUnpack = stdenv.hostPlatform.isLinux;
```
