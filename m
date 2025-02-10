From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.10.4 -> 0.10.6
Date: Mon, 10 Feb 2025 04:03:51 +0000
Message-ID: <380763.rc1948369165@nixpkgs.nixlore.dev>
In-Reply-To: <380763.patch.4758c02fc271@nixpkgs.nixlore.dev>
References: <380763@nixpkgs.nixlore.dev> <380763.patch.4758c02fc271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380763#discussion_r1948369165
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,24 +1,36 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "${placeholder "out"}/bin/tv";
> +  versionCheckProgramArg = [ "--version" ];
> +  # Fails on darwin with 'Error: Operation not permitted (os error 1)'
> +  doInstallCheck = !stdenv.hostPlatform.isDarwin;

```suggestion
```
This is completely unnecessary. We already use `testers.testVersion`, and this doesn't even support Darwin
