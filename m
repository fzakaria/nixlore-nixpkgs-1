From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebius-cli: init at 0.12.16
Date: Sun, 23 Feb 2025 01:07:17 +0000
Message-ID: <379312.rc1966640221@nixpkgs.nixlore.dev>
In-Reply-To: <379312.patch.6341220b8b1c@nixpkgs.nixlore.dev>
References: <379312@nixpkgs.nixlore.dev> <379312.patch.6341220b8b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379312#discussion_r1966640221
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebius-cli/package.nix b/pkgs/by-name/ne/nebius-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +      installShellCompletion --cmd nebius completion.zsh completion.bash completion.fish
> +    '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/nebius version
> +  '';

```suggestion
  nativeCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = [ "version" ];
  versionCheckProgram = "${placeholder "out"}/bin/nebius";

```
