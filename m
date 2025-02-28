From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 15:56:21 +0000
Message-ID: <375328.rc1975645496@nixpkgs.nixlore.dev>
In-Reply-To: <375328.rc1975540121@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.rc1975540121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975645496
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,63 @@
> +{
> +  stdenv,
> +  fetchFromGitea,
> +  makeWrapper,
> +  writeShellApplication,
> +  python3Packages,
> +  openssl,

I'm not really sure how to handle certificates as I don't usually work with them, but opening a page should be easy, with something like this:

```nix
      launcher = writeShellApplication {
        name = "xrsh";
        runtimeInputs = [
          python3Packages.twisted
          xdg-utils
        ];
        text = ''
          XRSH_ROOT="''${1}"
          XRSH_HOST="''${XRSH_HOST-localhost}"
          XRSH_PORT="''${XRSH_PORT-8080}"

          xdg-open "http://$XRSH_HOST:$XRSH_PORT"
          exec twistd -n web --listen "tcp:''${XRSH_PORT}" --path "''${XRSH_ROOT}"
        '';
      };
```
