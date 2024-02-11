From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripthaus: init at 0.5.1
Date: Sun, 11 Feb 2024 18:09:09 +0000
Message-ID: <286194.rc1485638961@nixpkgs.nixlore.dev>
In-Reply-To: <286194.patch.a8782abe6b93@nixpkgs.nixlore.dev>
References: <286194@nixpkgs.nixlore.dev> <286194.patch.a8782abe6b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286194#discussion_r1485638961
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scripthaus/package.nix b/pkgs/by-name/sc/scripthaus/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-GUZNPLBgqN1zBzCcPl7TB9/4/Yk4e7K6I20nVaM6ank=";
> +
> +  CGO_ENABLED = 1;
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/${pname}

```suggestion
    mv $out/bin/cmd $out/bin/scripthaus
```
to match `meta.mainProgram` - or maybe there's a flag that can be passed to achieve the same thing?
