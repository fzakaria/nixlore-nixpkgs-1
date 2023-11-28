From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbvnc: cleanup, fix cross compilation
Date: Tue, 28 Nov 2023 09:51:35 +0000
Message-ID: <270554.rc1407495938@nixpkgs.nixlore.dev>
In-Reply-To: <270554.patch.7afbfd384d51@nixpkgs.nixlore.dev>
References: <270554@nixpkgs.nixlore.dev> <270554.patch.7afbfd384d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270554#discussion_r1407495938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fbvnc/default.nix b/pkgs/tools/admin/fbvnc/default.nix
> @@ -1,30 +1,38 @@
> [...]
> -    mkdir -p "$out/bin"
> -    cp fbvnc "$out/bin"
> -    mkdir -p "$out/share/doc/${pname}"
> -    cp README* "$out/share/doc/${pname}"
> +    runHook preInstall
> +
> +    install -Dm555 fbvnc     -t "$out/bin"
> +    install -Dm444 README.md -t "$out/share/doc/$pname"

```suggestion
    install -Dm444 README.md -t "$out/share/doc/fbvnc"
```
nit
