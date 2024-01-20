From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-vanity-keygen: init at 0.0.7
Date: Sat, 20 Jan 2024 00:29:54 +0000
Message-ID: <282164.rc1460081146@nixpkgs.nixlore.dev>
In-Reply-To: <282164.patch.d1be19dd3ae7@nixpkgs.nixlore.dev>
References: <282164@nixpkgs.nixlore.dev> <282164.patch.d1be19dd3ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282164#discussion_r1460081146
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-vanity-keygen/package.nix b/pkgs/by-name/wi/wireguard-vanity-keygen/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  vendorHash = "sha256-F3AoN8NgXjePy7MmI8jzLDxaIZBCfOPRbe0ZYmt6vm8=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "WireGuard vanity key generator ";
> +    homepage = "https://github.com/axllent/wireguard-vanity-keygen";

```suggestion
    homepage = "https://github.com/axllent/wireguard-vanity-keygen";
    changelog = let
      versionWithoutDots = concatStrings (splitString "." version);
    in "https://github.com/axllent/wireguard-vanity-keygen/blob/develop/CHANGELOG.md#${versionWithoutDots}";
```
