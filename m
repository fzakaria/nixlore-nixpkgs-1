From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningstream: init at 0.4.3
Date: Mon, 03 Mar 2025 20:09:16 +0000
Message-ID: <385065.rc1978128433@nixpkgs.nixlore.dev>
In-Reply-To: <385065.rc1977514987@nixpkgs.nixlore.dev>
References: <385065@nixpkgs.nixlore.dev> <385065.rc1977514987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385065#discussion_r1978128433
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningstream/package.nix b/pkgs/by-name/li/lightningstream/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "version";
> +
> +  # Dummy config file is currently required to generate completions. This may be fixed
> +  # upstream; see https://github.com/PowerDNS/lightningstream/issues/85
> +  postInstall = ''

Using emulation for generating shell completions is not so clear-cut: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2443991607. Requiring emulation unconditionally for all cases of cross is seemingly a last resort. At least it would be nice to check if emulator is available via `stdenv.hostPlatform.emulatorAvailable buildPackages`.

Just bringing this up, as I've been bitten by unclear guidelines around generating completions under cross previously.
