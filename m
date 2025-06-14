From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deark: init at 1.7.0
Date: Sat, 14 Jun 2025 15:51:25 +0000
Message-ID: <412132.rc2147007913@nixpkgs.nixlore.dev>
In-Reply-To: <412132.patch.66c7ea582baa@nixpkgs.nixlore.dev>
References: <412132@nixpkgs.nixlore.dev> <412132.patch.66c7ea582baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412132#discussion_r2147007913
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deark/package.nix b/pkgs/by-name/de/deark/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    make man
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 deark $out/bin/deark
> +    install -Dm644 deark.1 $out/share/man/man1/deark.1

```suggestion
  nativeBuildInputs = [
    help2man
    installShellFiles
  ];
  postBuild = ''
    make man
  '';

  installPhase = ''
    runHook preInstall

    install -Dm755 deark $out/bin/deark
    installManPage deark.1
```

Sorry, didn't see this one
