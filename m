From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revolver: init at 0.2.3
Date: Sat, 28 Oct 2023 17:04:56 +0000
Message-ID: <263960.rc1375283493@nixpkgs.nixlore.dev>
In-Reply-To: <263960.patch.0f9c39b8070a@nixpkgs.nixlore.dev>
References: <263960@nixpkgs.nixlore.dev> <263960.patch.0f9c39b8070a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263960#discussion_r1375283493
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revolver/default.nix b/pkgs/development/tools/revolver/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    preInstall = "mkdir -p $out/bin";
> +
> +    installFlags = [ "PREFIX=$(out)" ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      cp revolver $out/bin/revolver

```suggestion
      install -Dm555 revolver -t $out/bin
```
