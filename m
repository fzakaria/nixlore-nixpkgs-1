From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2-cli: install shell completion
Date: Tue, 02 Jul 2024 11:26:39 +0000
Message-ID: <323666.rc1662348541@nixpkgs.nixlore.dev>
In-Reply-To: <323666.patch.ca245981f5a7@nixpkgs.nixlore.dev>
References: <323666@nixpkgs.nixlore.dev> <323666.patch.ca245981f5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323666#discussion_r1662348541
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/cli.nix b/pkgs/servers/nosql/influxdb2/cli.nix
> @@ -18,11 +19,19 @@ in buildGoModule {
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    vendorHash = "sha256-Ov0TPoMm0qi7kkWUUni677sCP1LwkT9+n3KHcAlQkDA=";
>    subPackages = [ "cmd/influx" ];
>  
>    ldflags = [ "-X main.commit=v${version}" "-X main.version=${version}" ];
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

See https://github.com/NixOS/nixpkgs/issues/308283
