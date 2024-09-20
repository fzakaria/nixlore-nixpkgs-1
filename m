From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harbor-cli: init at 0.0.1
Date: Fri, 20 Sep 2024 07:56:00 +0000
Message-ID: <343180.rc1768161437@nixpkgs.nixlore.dev>
In-Reply-To: <343180.patch.ec537c2c0306@nixpkgs.nixlore.dev>
References: <343180@nixpkgs.nixlore.dev> <343180.patch.ec537c2c0306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343180#discussion_r1768161437
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harbor-cli/package.nix b/pkgs/by-name/ha/harbor-cli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/goharbor/harbor-cli/cmd/harbor/internal/version.Version=${version}"
> +  ];
> +
> +  postInstall = ''

See https://github.com/NixOS/nixpkgs/issues/308283. This is counterintuitive tho
```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
