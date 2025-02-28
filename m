From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 11:21:02 +0000
Message-ID: <375328.rc1975247888@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975247888
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    in
> +    ''
> +      runHook preInstall
> +
> +      mkdir -p $out/{bin,share/xrsh}
> +      cp -r -t $out/share/xrsh index.html src xrsh.ico xrsh.svg
> +
> +      makeWrapper ${lib.getExe launcher} $out/bin/xrsh

Don't forget to break the line ;)

```suggestion
      makeWrapper ${lib.getExe launcher} $out/bin/xrsh \
```
