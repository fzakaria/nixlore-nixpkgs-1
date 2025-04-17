From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldboot: init at 0.0.10
Date: Thu, 17 Apr 2025 18:45:01 +0000
Message-ID: <387127.rc2049478901@nixpkgs.nixlore.dev>
In-Reply-To: <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
References: <387127@nixpkgs.nixlore.dev> <387127.patch.d28aef0ba96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387127#discussion_r2049478901
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    openssl
> +  ];
> +
> +  # Tests require networking, so skip them for now
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```
At the moment it would just set the `nativeInstallCheck` env variable
