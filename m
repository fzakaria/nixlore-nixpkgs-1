From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry-dmenu: init at 0.2.2
Date: Fri, 07 Mar 2025 14:07:23 +0000
Message-ID: <387479.rc1985118891@nixpkgs.nixlore.dev>
In-Reply-To: <387479.patch.b5fd59113df5@nixpkgs.nixlore.dev>
References: <387479@nixpkgs.nixlore.dev> <387479.patch.b5fd59113df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387479#discussion_r1985118891
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinentry-dmenu/package.nix b/pkgs/by-name/pi/pinentry-dmenu/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "pinentry-dmenu";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ritze";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-FmP9tI/oU7VM8x+Wu6bbeg1CVopZc6oOWnd4qUptVV8=";

```suggestion
    repo = "pinentry-dmenu";
    tag = finalAttrs.version;
    hash = "sha256-FmP9tI/oU7VM8x+Wu6bbeg1CVopZc6oOWnd4qUptVV8=";
```
use of pname like that is discouraged as it breaks overrides
