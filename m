From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktoppr: init at 0.5
Date: Tue, 10 Jun 2025 17:18:31 +0000
Message-ID: <397284.rc2138408270@nixpkgs.nixlore.dev>
In-Reply-To: <397284.patch.c14fae8ce3cc@nixpkgs.nixlore.dev>
References: <397284@nixpkgs.nixlore.dev> <397284.patch.c14fae8ce3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397284#discussion_r2138408270
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktoppr/package.nix b/pkgs/by-name/de/desktoppr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [
> +    swift
> +    swiftpm
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $(swiftpmBinPath)/desktoppr -m 755 $out/bin/desktoppr

```suggestion
    install -Dm755 $(swiftpmBinPath)/desktoppr -t $out/bin
```
