From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarlint-ls: init at 3.5.1.75119
Date: Tue, 21 May 2024 07:56:01 +0000
Message-ID: <313158.rc1607818738@nixpkgs.nixlore.dev>
In-Reply-To: <313158.patch.07f5f277e1eb@nixpkgs.nixlore.dev>
References: <313158@nixpkgs.nixlore.dev> <313158.patch.07f5f277e1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313158#discussion_r1607818738
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      '';
> +    };
> +
> +    updateScript =
> +    let pkgFile = builtins.toString ./package.nix;
> +    in
> +    writeScript "update-${pname}" ''
> +      #!/usr/bin/env nix-shell

Maybe consider using `writeShellApplication` instead? This is a lot cleaner and also runs ShellCheck for you on the script itself
```nix
lib.getExe (writeShellApplication {
  name = "...";
  runtimeInputs = [curl pcre common-updater-scripts jq gnused];
  text = ''
    LATEST_TAG = ...
    #...
  '';
})
```
