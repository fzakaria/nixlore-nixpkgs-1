From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonpalace: init at 0.12.0
Date: Thu, 30 Jan 2025 22:30:07 +0000
Message-ID: <376098.rc1936377797@nixpkgs.nixlore.dev>
In-Reply-To: <376098.rc1935825219@nixpkgs.nixlore.dev>
References: <376098@nixpkgs.nixlore.dev> <376098.rc1935825219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376098#discussion_r1936377797
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonpalace/package.nix b/pkgs/by-name/mo/moonpalace/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-e5G+28cgUJvUpS1CX/Tinn3gDK8fNEcJi8uv9xMR+5o=";
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = [ "--version" ];
> +  doInstallCheck = true;
> +  dontVersionCheck = true; # FIXME: run `HOME='' moonpalace --version` will fail, need to be fixed

The issue is that call(s) to `os.UserHomeDir()` lies on the callpath of an `init()` function, so there's no easy way to patch this out. 

`pkgs/applications/virtualization/lima/default.nix` describes a similar issue, and has a suitable workaround. Adapted to your `package.nix`, and we get something like

```nix
postInstallCheck = ''
  cutVersion="$(HOME="$(mktemp -d)" $out/bin/${pname} --version | cut -d ' ' -f 3)"
  echo "$cutVersion" vs v${version}

  if [[ "$cutVersion" != v${version} ]]; then
    return 1
  fi
'';
```
