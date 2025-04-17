From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usque: init at 1.4.1
Date: Thu, 17 Apr 2025 00:56:57 +0000
Message-ID: <399064.rc2048017626@nixpkgs.nixlore.dev>
In-Reply-To: <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
References: <399064@nixpkgs.nixlore.dev> <399064.patch.80b321b88f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399064#discussion_r2048017626
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usque/package.nix b/pkgs/by-name/us/usque/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --zsh <($out/bin/usque completion zsh)
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";

I believe this is unnecessary b/c meta.mainProgram = pname
