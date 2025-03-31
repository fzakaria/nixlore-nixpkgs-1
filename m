From: "Kiyotoko" <Kiyotoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JavaFX can not find glassgtk3
Date: Mon, 31 Mar 2025 21:02:12 +0000
Message-ID: <338165.c2767390426@nixpkgs.nixlore.dev>
In-Reply-To: <338165@nixpkgs.nixlore.dev>
References: <338165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338165#issuecomment-2767390426
X-GitHub-Login: Kiyotoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was anyone able to find a solution? I have just encountered this...

For me personally, the best solution was something inspired by @leana8959 by adding this to my nix shell build inputs:

```nix
buildInputs = [
    (pkgs.jdk17.override { enableJavaFX = true; })
  ];
```

This works because it directly includes JavaFX into the JDK. I have used and tested JDK 17, but I think you should be able to use any other version.

Again, this does not fix the underlying issue that Java can not find the libraries in your home directory. Instead, it directly includes the libraries into your JDK and  uses them.
