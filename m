From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.soundcard init at 0.4.3
Date: Sun, 02 Jun 2024 21:40:50 +0000
Message-ID: <313995.rc1623657220@nixpkgs.nixlore.dev>
In-Reply-To: <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
References: <313995@nixpkgs.nixlore.dev> <313995.patch.b74c97b315b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313995#discussion_r1623657220
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundcard/default.nix b/pkgs/development/python-modules/soundcard/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "SoundCard";
> +  version = "0.4.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-QQg1UUuhCAmAPLmIfUJw85K1nq82WRW7lFFq8/ix0Dc=";
> +  };

IIRC `pname` is no longer allowed to contain uppercase characters. This means you can no longer do `inherit pname` in `fetchPypi`.

```suggestion
  pname = "soundcard";
  version = "0.4.3";
  pyproject = true;

  src = fetchPypi {
    pname = "SoundCard";
    inherit version;
    hash = "sha256-QQg1UUuhCAmAPLmIfUJw85K1nq82WRW7lFFq8/ix0Dc=";
  };
```
