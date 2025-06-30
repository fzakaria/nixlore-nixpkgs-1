From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Mon, 30 Jun 2025 17:22:18 +0000
Message-ID: <404962.rc2175559602@nixpkgs.nixlore.dev>
In-Reply-To: <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2175559602
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  build-system = [
> +    python3Packages.setuptools
> +  ];
> +
> +  dependencies = [
> +    python3Packages.asgiref
> +    python3Packages.beautifulsoup4
> +    python3Packages.bleach

```suggestion
  dependencies = with python3Packages; [
    asgiref
    beautifulsoup4
    bleach
```
... and so on, also for `build-system`, `nativeCheckInputs`
