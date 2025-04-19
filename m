From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: make overridable
Date: Sat, 19 Apr 2025 15:05:13 +0000
Message-ID: <399999.rc2051500294@nixpkgs.nixlore.dev>
In-Reply-To: <399999.rc2051472033@nixpkgs.nixlore.dev>
References: <399999@nixpkgs.nixlore.dev> <399999.rc2051472033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399999#discussion_r2051500294
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -69,7 +69,7 @@ let
>    });
>  
>  in

For example, if you put them into finalAttrs, when you have to change source version, you can easily override them with

```nix
pocket-id.overrideAttrs (prev: {
  version = "0.49.0";

  src = prev.src.overrideAttrs {
    hash = "";
  };

  backend = prev.backend.overrideAttrs {
    vendorHash = "";
  };

  frontend = prev.frontend.overrideAttrs {
    npmDepsHash = "";
  };
})
```

So we don't have to copy definition of `backend` and `frontend` again.
