From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dscanner: init at 0.15.2
Date: Thu, 24 Apr 2025 19:35:44 +0000
Message-ID: <400353.rc2059105682@nixpkgs.nixlore.dev>
In-Reply-To: <400353.patch.1d916135fc33@nixpkgs.nixlore.dev>
References: <400353@nixpkgs.nixlore.dev> <400353.patch.1d916135fc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400353#discussion_r2059105682
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dscanner/package.nix b/pkgs/by-name/ds/dscanner/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 bin/dscanner -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Swiss-army knife for D source code";
> +    changelog = "https://github.com/dlang-community/D-Scanner/releases/tag/${src.rev}";

```suggestion
    changelog = "https://github.com/dlang-community/D-Scanner/releases/tag/v${version}";
```
