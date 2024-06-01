From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add aarch64-linux support
Date: Sat, 01 Jun 2024 12:42:30 +0000
Message-ID: <316345.rc1623215487@nixpkgs.nixlore.dev>
In-Reply-To: <316345.patch.fb63b3bb393b@nixpkgs.nixlore.dev>
References: <316345@nixpkgs.nixlore.dev> <316345.patch.fb63b3bb393b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316345#discussion_r1623215487
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitnuro/default.nix b/pkgs/applications/version-management/gitnuro/default.nix
> @@ -12,10 +12,19 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-7yne9dD/7VT+H4tIBJvpOf8ksECCpoNAa8TSmFmjYMw=";
> +    }
> +    else if stdenv.hostPlatform.system == "aarch64-linux" then
> +    {
> +      url = "https://github.com/JetpackDuba/Gitnuro/releases/download/v${version}/Gitnuro-linux-arm_aarch64-${version}.jar";
> +      hash = "sha256-6TRQfIhaKBjNPn3tEVWoUF92JAmwlHUtQZE8gKEZ/ZI=";
> +    }
> +    else throw "Unsupported architecture"

```suggestion
    else throw "Unsupported architecture: ${stdenv.hostPlatform.system}"
```
