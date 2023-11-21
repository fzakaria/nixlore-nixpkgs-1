From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zs: init at 0.4.1
Date: Tue, 21 Nov 2023 19:05:07 +0000
Message-ID: <265245.rc1401045630@nixpkgs.nixlore.dev>
In-Reply-To: <265245.patch.f32f9e80464b@nixpkgs.nixlore.dev>
References: <265245@nixpkgs.nixlore.dev> <265245.patch.f32f9e80464b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265245#discussion_r1401045630
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zs/package.nix b/pkgs/by-name/zs/zs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    go test ./...
> +  '';
> +

```suggestion
```
Not needed since `buildGoModule` runs tests by default
https://github.com/NixOS/nixpkgs/blob/e1d09cc0fd2d759880a040ec1afc55f6e5cd7121/pkgs/build-support/go/module.nix#L265-L276
