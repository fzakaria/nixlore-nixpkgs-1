From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trdsql: init at 1.1.0
Date: Fri, 31 Jan 2025 18:55:48 +0000
Message-ID: <378213.rc1937777966@nixpkgs.nixlore.dev>
In-Reply-To: <378213.patch.6f8174705943@nixpkgs.nixlore.dev>
References: <378213@nixpkgs.nixlore.dev> <378213.patch.6f8174705943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378213#discussion_r1937777966
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trdsql/package.nix b/pkgs/by-name/tr/trdsql/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    if [[ "$result" != "$expected" ]]; then
> +      echo "Test gave '$result'. Expected: '$expected'"
> +      exit 1
> +    fi
> +
> +    runHook postInstallCheck
> +  '';
> +

```suggestion

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";

```
