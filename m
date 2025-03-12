From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-findutils: init at 0.7.0
Date: Wed, 12 Mar 2025 23:13:52 +0000
Message-ID: <389352.rc1992417268@nixpkgs.nixlore.dev>
In-Reply-To: <389352.rc1992357593@nixpkgs.nixlore.dev>
References: <389352@nixpkgs.nixlore.dev> <389352.rc1992357593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389352#discussion_r1992417268
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-findutils/package.nix b/pkgs/by-name/uu/uutils-findutils/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # assertion failed: deps.get_output_as_string().contains("./test_data/simple/subdir")
> +    "--skip=find::tests::test_find_newer_xy_before_changed_time"
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +

this should work:
```nix
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/find";
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
```
