From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyphernetes: init at v0.17.0
Date: Fri, 14 Mar 2025 22:47:37 +0000
Message-ID: <369554.rc1996391695@nixpkgs.nixlore.dev>
In-Reply-To: <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
References: <369554@nixpkgs.nixlore.dev> <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369554#discussion_r1996391695
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  vendorHash = "sha256-QthLrLhi+hWngtc11nyFPU63exHZ0mh3IWWa8YHXFPA=";
> +  subPackages = [ "cmd/cyphernetes" ];
> +  doCheck = false; # Tests need a kubeconfig with an active context configured
> +  preBuild = ''
> +    cp -r ${cyphernetes-web-ui} cmd/cyphernetes/web/
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

This would only update what is "controlled by" `buildGoModule`: `version`, `src.hash`, `vendorHash`.
To also update the `pnpmDeps.hash` in `cyphernetes-web-ui`, you can mark it as a `nix-update` subpackage (this has nothing to do with `buildGoModule`'s `subPackages`):

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--subpackage"
      "cyphernetes-web-ui"
    ];
  };
```
