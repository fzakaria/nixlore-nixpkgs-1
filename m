From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Thu, 21 Nov 2024 21:22:21 +0000
Message-ID: <303669.rc1852923929@nixpkgs.nixlore.dev>
In-Reply-To: <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.patch.0b87335cf68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1852923929
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,37 +1,138 @@
> [...]
> +        in
> +        {
> +          mainProgram = "plover";
> +          broken = stdenv.hostPlatform.isDarwin;
> +          description = "OpenSteno Plover stenography software";
> +          maintainers = builtins.attrValue {
> +            inherit (maintainers) FirelightFlagboy twey kovirobi;
> +          };

```suggestion
          maintainers = with maintainers; [
          	FirelightFlagboy
          	twey
          	kovirobi
         ];
```
