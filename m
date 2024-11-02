From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudpan189-go: init at 0.1.3
Date: Sat, 02 Nov 2024 09:24:55 +0000
Message-ID: <312964.rc1826533323@nixpkgs.nixlore.dev>
In-Reply-To: <312964.patch.627542ea2d29@nixpkgs.nixlore.dev>
References: <312964@nixpkgs.nixlore.dev> <312964.patch.627542ea2d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312964#discussion_r1826533323
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudpan189-go/package.nix b/pkgs/by-name/cl/cloudpan189-go/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # Dirty way to fix dependency issue
> +    overrideModAttrs = _: {
> +      postInstall = ''
> +        sed -i '/go:linkname/d' $out/github.com/tickstep/library-go/expires/expires.go
> +      '';
> +    };
> +
> +    doCheck = false;

```suggestion
    doCheck = true;
```
