From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkbrr: init at 1.11.0
Date: Sat, 17 May 2025 14:09:41 +0000
Message-ID: <407691.rc2094131649@nixpkgs.nixlore.dev>
In-Reply-To: <407691.patch.2c83accecfa8@nixpkgs.nixlore.dev>
References: <407691@nixpkgs.nixlore.dev> <407691.patch.2c83accecfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407691#discussion_r2094131649
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=v${finalAttrs.version}"
> +    "-X main.buildTime=unknown"
> +  ];
> +
> +  doCheck = true;

```suggestion
  doCheck = true;
  
  doInstallCheck = true;
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
```

To verify that version overriding is effective
https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
