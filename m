From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 03:44:31 +0000
Message-ID: <265783.rc1398057877@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398057877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      cp -R {build-cli,node_modules} $out
> +      runHook postInstall
> +    '';
> +
> +    # needs to be wrapped with nodejs so that it can be executed
> +    postInstall = ''
> +      chmod +x $out/build-cli/bwdc.js
> +      makeWrapper $out/build-cli/bwdc.js $out/bin/${pname} --prefix PATH:"${lib.makeBinPath [nodejs_18]}"

```suggestion
      makeWrapper $out/build-cli/bwdc.js $out/bin/bitwarden-directory-connector --prefix PATH:"${lib.makeBinPath [nodejs_18]}"
```
