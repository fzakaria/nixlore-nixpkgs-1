From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Sun, 02 Feb 2025 11:36:04 +0000
Message-ID: <336191.rc1938469418@nixpkgs.nixlore.dev>
In-Reply-To: <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev> <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#discussion_r1938469418
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "badabing2005";
> +    repo = "PixelFlasher";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-bksTk6Zbj8/4FQ7gUGXfJa+kkJE/bFbJF7A4AY6zIRk=";
> +  };
> +
> +  disabled = python3.pythonOlder "3.11";

```suggestion
```
Pointless when using stdenv.mkDerivation.

Add `meta.broken = lib.versionOlder python3.version "3.11";` instead.
