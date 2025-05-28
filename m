From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3{13,14}FreeThreading: pass interpreter as self
Date: Wed, 28 May 2025 16:56:52 +0000
Message-ID: <411797.rc2112359518@nixpkgs.nixlore.dev>
In-Reply-To: <411797.patch.f83e7a305fbb@nixpkgs.nixlore.dev>
References: <411797@nixpkgs.nixlore.dev> <411797.patch.f83e7a305fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411797#discussion_r2112359518
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6628,10 +6628,12 @@ with pkgs;
> [...]
>    # https://py-free-threading.github.io
>    python313FreeThreading = python313.override {
> +    self = python313FreeThreading;
>      pythonAttr = "python313FreeThreading";
>      enableGIL = false;
>    };
>    python314FreeThreading = python314.override {
> +    self = python313FreeThreading;

```suggestion
    self = python314FreeThreading;
```
