From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 11:26:01 +0000
Message-ID: <368138.rc1905316003@nixpkgs.nixlore.dev>
In-Reply-To: <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev> <368138.patch.3e01957c7e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#discussion_r1905316003
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16906,6 +16906,14 @@ with pkgs;
> [...]
>  
> +  rquickshare-legacy =
> +    (callPackage ../by-name/rq/rquickshare/package.nix { app-type = "legacy"; }).overrideAttrs
> +      (old: {
> +        passthru = (old.passthru or { }) // {
> +          updateScript = null;
> +        };
> +      });

```suggestion
  rquickshare-legacy = rquickshare.override { app-type = "legacy"; };
```
