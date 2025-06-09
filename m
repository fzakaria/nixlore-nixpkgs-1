From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tint: init at 0.1.6
Date: Mon, 09 Jun 2025 17:09:39 +0000
Message-ID: <415360.rc2136100316@nixpkgs.nixlore.dev>
In-Reply-To: <415360.patch.52a4cdaeaeac@nixpkgs.nixlore.dev>
References: <415360@nixpkgs.nixlore.dev> <415360.patch.52a4cdaeaeac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415360#discussion_r2136100316
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tint/package.nix b/pkgs/by-name/ti/tint/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = null;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +

See if you can add these two lines:

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [
    versionCheckHook
  ];

```

https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
