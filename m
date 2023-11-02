From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix aarch64-linux builds
Date: Thu, 02 Nov 2023 23:07:44 +0000
Message-ID: <265108.rc1380873497@nixpkgs.nixlore.dev>
In-Reply-To: <265108.patch.ac16e103e170@nixpkgs.nixlore.dev>
References: <265108@nixpkgs.nixlore.dev> <265108.patch.ac16e103e170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265108#discussion_r1380873497
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -53,7 +53,13 @@ stdenv.mkDerivation rec {
> [...]
> -    outputHash = "sha256-KDJ8QmpwGb2lOdwWEl5y62pJiqEvpI59StfQZrN1PPE=";
> +    outputHash =
> +      let
> +        inherit (stdenv.hostPlatform) system;
> +      in
> +      if system == "aarch64-linux" then
> +        "sha256-Fkfq8vBfNXdndVb17aZOTvIOAyiccDzyuFvg6kDy7QI="
> +      else "sha256-KDJ8QmpwGb2lOdwWEl5y62pJiqEvpI59StfQZrN1PPE=";

```suggestion
    outputHash = {
      aarch64-linux = "sha256-Fkfq8vBfNXdndVb17aZOTvIOAyiccDzyuFvg6kDy7QI=";
      x86_64-linux = "sha256-KDJ8QmpwGb2lOdwWEl5y62pJiqEvpI59StfQZrN1PPE=";
    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
