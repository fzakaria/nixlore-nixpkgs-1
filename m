From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] chart-releaser: init at v1.6.1
Date: Tue, 21 May 2024 18:27:04 +0000
Message-ID: <313376.rc1608761676@nixpkgs.nixlore.dev>
In-Reply-To: <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev> <313376.patch.ac4f42209281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376#discussion_r1608761676
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  doCheck = false;
> +  doInstallCheck = false;
> +
> +  vendorHash = "sha256-S/V1kTgD/cXaJNYpPPNjM9ya2zv6Bsy/YBn7I/1EjwI=";
> +
> +  postPatch = ''
> +    substituteInPlace pkg/config/config.go \
> +      --replace "\"/etc/ct\"," "\"$out/etc/ct\","

> substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'pkg/config/config.go')
substituteStream(): WARNING: pattern \"/etc/ct\"\, doesn't match anything in file 'pkg/config/config.go'

```suggestion
    substituteInPlace pkg/config/config.go \
      --replace-fail "/etc/cr" "$out/etc/cr"
```
