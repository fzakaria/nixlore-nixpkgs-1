From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi: 8.5.6 -> 8.6.9
Date: Sat, 16 Nov 2024 04:51:01 +0000
Message-ID: <355103.rc1844907170@nixpkgs.nixlore.dev>
In-Reply-To: <355103.patch.0fcf5c1a61eb@nixpkgs.nixlore.dev>
References: <355103@nixpkgs.nixlore.dev> <355103.patch.0fcf5c1a61eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355103#discussion_r1844907170
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [ dpkg ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    dpkg-deb -x $src ./
> +    runHook postUnpack
> +  '';

```suggestion
  unpackPhase = ''
    runHook preUnpack
    
    dpkg-deb -x $src ./
    
    runHook postUnpack
  '';
```
