From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Mon, 05 Aug 2024 09:01:26 +0000
Message-ID: <274052.rc1703783915@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1703783915
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    '';
> +    distPhase = "true";
> +
> +    passthru = {
> +      tests = {
> +        inherit (nixosTests) draupnir;
> +      };
> +      updateScript = ./update.sh;

Is there anything special here, that `nix-update-script` couldn't handle? It can also deal with updating the Yarn cache hash in the derivation.

```suggestion
      updateScript = nix-update-script { };
```
