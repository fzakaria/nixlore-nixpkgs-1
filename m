From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pushup: init at 0.2
Date: Sat, 23 Dec 2023 03:09:11 +0000
Message-ID: <276158.rc1435452032@nixpkgs.nixlore.dev>
In-Reply-To: <276158.patch.33b740ff552c@nixpkgs.nixlore.dev>
References: <276158@nixpkgs.nixlore.dev> <276158.patch.33b740ff552c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276158#discussion_r1435452032
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushup/package.nix b/pkgs/by-name/pu/pushup/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${
> +      lib.makeBinPath (with pkgs; [ go ])
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pushup web framework for Go";

```suggestion
    description = "A web framework for Go";
```
We don't want the package name at the start of the description.
