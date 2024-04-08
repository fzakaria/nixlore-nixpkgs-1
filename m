From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 10:56:28 +0000
Message-ID: <299429.rc1555624337@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1553802123@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1553802123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555624337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,53 +1,85 @@
> [...]
> +
> +    wrapProgram $out/bin/nix_outdated \
> +        --prefix PATH : ${lib.makeBinPath [nix-visualize]}
> +
> +    wrapProgram $out/bin/provenance \
> +        --prefix PATH : ${lib.makeBinPath [nix]}
> +
> +  '';

something like

```suggestion
  postInstall = ''
    for program in sbomnix nixgraph vulnxscan nix_outdated provenance; do
      wrapProgram $out/bin/$program \
        --prefix PATH : ${lib.makeBinPath [nix nix-visualize graphviz grype vulnix]}
    done
  '';
```
