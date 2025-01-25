From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpl3550cdw: init at 1.0.2-0
Date: Sat, 25 Jan 2025 18:33:28 +0000
Message-ID: <368205.rc1929590506@nixpkgs.nixlore.dev>
In-Reply-To: <368205.patch.f233c4508394@nixpkgs.nixlore.dev>
References: <368205@nixpkgs.nixlore.dev> <368205.patch.f233c4508394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368205#discussion_r1929590506
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpl3550cdw/package.nix b/pkgs/by-name/cu/cups-brother-dcpl3550cdw/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +  unpackPhase = "dpkg-deb -x $src $out";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    substituteInPlace $out/opt/brother/Printers/${model}/lpd/filter_${model} \
> +      --replace-fail /usr/bin/perl ${perl}/bin/perl \

```suggestion
      --replace-fail /usr/bin/perl ${lib.getExe perl} \
```
