From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 09:38:59 +0000
Message-ID: <398813.rc2048603785@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048603785
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "geph-official";
> +    repo = "geph5";
> +    rev = "geph5-client-v${finalAttrs.version}";
> +    hash = "sha256-oq/aPh60QtBQ+tdX7j1NaCCe8G5THsrqAd4Is4yc9fA=";
> +  };
> +
> +  cargoHash = "sha256-jzjCTQRhUr2Eif6/AzZCZSrKjNbJdR60qgZ6xQ87B1w=";
> +

```suggestion

  postPatch = ''
    substituteInPlace binaries/geph5-client/src/vpn/*.sh \
      --replace-fail 'PATH=' 'PATH=${binPath}:'
  '';
```
