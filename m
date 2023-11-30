From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbootimage: init at 2.3-unstable-2022-05-26
Date: Thu, 30 Nov 2023 07:10:41 +0000
Message-ID: <270950.rc1410240107@nixpkgs.nixlore.dev>
In-Reply-To: <270950@nixpkgs.nixlore.dev>
References: <270950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270950#discussion_r1410240107
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mkbootimage/default.nix b/pkgs/tools/misc/mkbootimage/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [ libelf pcre ];
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace "git rev-parse --short HEAD" "echo nix"
> +  '';
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
    runHook preInstall
```
