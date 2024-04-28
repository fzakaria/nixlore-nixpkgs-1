From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecthelper: init at 0.5.1
Date: Sun, 28 Apr 2024 21:26:34 +0000
Message-ID: <292183.rc1582397108@nixpkgs.nixlore.dev>
In-Reply-To: <292183.patch.0641cf8f2bb9@nixpkgs.nixlore.dev>
References: <292183@nixpkgs.nixlore.dev> <292183.patch.0641cf8f2bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292183#discussion_r1582397108
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projecthelper/package.nix b/pkgs/by-name/pr/projecthelper/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -vr ./projecthelper $out/bin/projecthelper
> +    installManPage ./manpages/projecthelper.1.gz
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp -vr ./projecthelper $out/bin/projecthelper
    installManPage ./manpages/projecthelper.1.gz
    runHook postInstall
  '';
```
