From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arp-scan-rs: init at 0.14.0
Date: Tue, 07 Jan 2025 20:11:07 +0000
Message-ID: <371897.rc1905986137@nixpkgs.nixlore.dev>
In-Reply-To: <371897.patch.f8f1384ae8f7@nixpkgs.nixlore.dev>
References: <371897@nixpkgs.nixlore.dev> <371897.patch.f8f1384ae8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371897#discussion_r1905986137
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arp-scan-rs/package.nix b/pkgs/by-name/ar/arp-scan-rs/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-+Ph5k3qaK4USggTnZqyOdH6oKv5Xr2/NeQ9C0Q6g5sQ=";
> +
> +  preCheck = ''
> +    # Test fails
> +    substituteInPlace src/network.rs \
> +      --replace-fail 'Some("one.one.one.one".to_string())' 'None'
> +  '';
> +

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = [ "${placeholder "out"}/bin/arp-scan" ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

  passthru.updateScript = nix-update-script { };

```
