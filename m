From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powersploit: init at 3.0.0-unstable-2020-08-22
Date: Tue, 09 Jan 2024 11:42:32 +0000
Message-ID: <279790.rc1445985005@nixpkgs.nixlore.dev>
In-Reply-To: <279790.patch.d37cc3f3e6c9@nixpkgs.nixlore.dev>
References: <279790@nixpkgs.nixlore.dev> <279790.patch.d37cc3f3e6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279790#discussion_r1445985005
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powersploit/package.nix b/pkgs/by-name/po/powersploit/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/share/powersploit
> +    cp -a --no-preserve=ownership * $out/share/powersploit
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mattifestation/PowerSploit";

We don't know if the project is becoming active again. Then we have the changelog entry for tools (e.g., `nix-update`) which will add a link to the commit message.

```suggestion
    changelog = "https://github.com/PowerShellMafia/PowerSploit/releases/tag/v${version}";
```
