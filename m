From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 17 Apr 2025 10:37:02 +0000
Message-ID: <398813.rc2048687730@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2048687730
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph5/package.nix b/pkgs/by-name/ge/geph5/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-jzjCTQRhUr2Eif6/AzZCZSrKjNbJdR60qgZ6xQ87B1w=";
> +
> +  postPatch = ''
> +    substituteInPlace binaries/geph5-client/src/vpn/*.sh \
> +      --replace-fail 'PATH=' 'PATH=${binPath}:'
> +  '';
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    copyDesktopItems
  ];
```
