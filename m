From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 22:54:12 +0000
Message-ID: <325824.rc1673145135@nixpkgs.nixlore.dev>
In-Reply-To: <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1673145135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -35,18 +35,36 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
> +      if (( ''${#files[@]} == 0 )); then
> +        echo "Failed to find endpoint replacement string"
> +        exit 1
> +      fi
> +
> +      substituteInPlace "''${files[@]}" \
> +        --replace-fail NIXPKGS_BUILD_ENTE_PUBLIC_ENDPOINT "$NIXPKGS_BUILD_ENTE_PUBLIC_ENDPOINT"
> +    '';

```
nix-repl> ente-web.meta
{
  available = true;
  broken = false;
  insecure = false;
  name = "ente-web-0.9.5";
  outputsToInstall = [ ... ];
  position = "/home/hexa/git/nixos/master/pkgs/by-name/en/ente-web/package.nix:14";
  unfree = false;
  unsupported = false;
}
```

No clue what the idea here is, but we're loosing proper metadata on the attribute.
