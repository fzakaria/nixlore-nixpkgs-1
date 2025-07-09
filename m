From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: move from binaries to js execution
Date: Wed, 09 Jul 2025 12:51:38 +0000
Message-ID: <419881.rc2194959667@nixpkgs.nixlore.dev>
In-Reply-To: <419881.patch.f28c18709b88@nixpkgs.nixlore.dev>
References: <419881@nixpkgs.nixlore.dev> <419881.patch.f28c18709b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419881#discussion_r2194959667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -1,71 +1,46 @@
> [...]
>      runHook preInstall
>  
> -    install "${os}-${arch}/${executableName}" -Dm755 -t "$out"/bin
> +    mkdir -p $out/share/${finalAttrs.pname}
> +    cp -r ./* $out/share/${finalAttrs.pname}/
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/copilot-language-server \
> +      --add-flags $out/lib/${finalAttrs.pname}/main.js

```suggestion
    mkdir -p $out/share/copilot-language-server
    cp -r ./* $out/share/copilot-language-server/

    makeWrapper ${lib.getExe nodejs} $out/bin/copilot-language-server \
      --add-flags $out/lib/copilot-language-server/main.js
```
see issue with overuse of pname
