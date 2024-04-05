From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Fri, 05 Apr 2024 14:53:19 +0000
Message-ID: <299429.rc1553802123@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.70cabcb4d5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1553802123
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

```suggestion
  postInstall = ''
    wrapProgram $out/bin/sbomnix \
        --prefix PATH : ${lib.makeBinPath [nix graphviz]}
    wrapProgram $out/bin/nixgraph \
        --prefix PATH : ${lib.makeBinPath [nix graphviz]}
    wrapProgram $out/bin/vulnxscan \
        --prefix PATH : ${lib.makeBinPath [grype nix vulnix]}
    wrapProgram $out/bin/nix_outdated \
        --prefix PATH : ${lib.makeBinPath [nix-visualize]}
    wrapProgram $out/bin/provenance \
        --prefix PATH : ${lib.makeBinPath [nix]}
  '';
```
I would love to combine those but I am not sure how. We could say we wrap all program with the same PATH since they are not in seperate outputs and we can't save any closure size here anyway
