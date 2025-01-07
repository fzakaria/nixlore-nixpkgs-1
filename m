From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluelog: init at 1.1.2
Date: Tue, 07 Jan 2025 15:25:49 +0000
Message-ID: <371343.rc1905622884@nixpkgs.nixlore.dev>
In-Reply-To: <371343.patch.e0182f1cb8a4@nixpkgs.nixlore.dev>
References: <371343@nixpkgs.nixlore.dev> <371343.patch.e0182f1cb8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371343#discussion_r1905622884
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluelog/package.nix b/pkgs/by-name/bl/bluelog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    make
> +  '';
> +
> +  buildInputs = [ bluez ];
> +
> +  checkPhase = ''
> +    $out/bin/bluelog -h > /dev/null
> +  '';

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
```
