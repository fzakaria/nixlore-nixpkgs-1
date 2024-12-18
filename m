From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplumber: init at 0.39.2
Date: Wed, 18 Dec 2024 15:19:09 +0000
Message-ID: <344346.rc1890413858@nixpkgs.nixlore.dev>
In-Reply-To: <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
References: <344346@nixpkgs.nixlore.dev> <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344346#discussion_r1890413858
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "evdev-0.12.2" = "sha256-OUU7QQnC3sgq0WwlWrm+ymustTtAoNqXhoZ/wixcgeY=";
> +      "virtual-usb-0.1.0" = "sha256-1apEKO5C9TjZ9IUJfvPOEvwq+mwsUSa5m0S7YSi2whw=";
> +    };
> +  };

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-pcbW/Od5f+hFCrVpH2yioq+qCmlZ1m3TbUc6rBkYCEs=";
```
Recently we added a new fetcher that supports git repositories. This has the benefit that you don't need to copy Cargo.lock to nixpkgs.
