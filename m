From: "no-materials" <no-materials@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mini-redis: init at 0.4.1
Date: Sun, 11 May 2025 11:05:05 +0000
Message-ID: <405626.rc2083489529@nixpkgs.nixlore.dev>
In-Reply-To: <405626.rc2083291239@nixpkgs.nixlore.dev>
References: <405626@nixpkgs.nixlore.dev> <405626.rc2083291239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405626#discussion_r2083489529
X-GitHub-Login: no-materials
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mini-redis/package.nix b/pkgs/by-name/mi/mini-redis/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    openssl
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";

I initially tried without setting the `versionCheckProgram`, however the following error occurs:
```
> versionCheckHook: /nix/store/27s8pxsggfc7r8ajw14fgq1fdaraid2v-mini-redis-0.4.1/bin/mini-redis was not found,
 or is not an executable
```
[Seems like](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) the default is `${placeholder "out"}/bin/${pname}` .
