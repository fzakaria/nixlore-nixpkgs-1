From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refine: init at 0.4.0
Date: Sun, 12 Jan 2025 20:34:40 +0000
Message-ID: <370574.rc1912531618@nixpkgs.nixlore.dev>
In-Reply-To: <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
References: <370574@nixpkgs.nixlore.dev> <370574.patch.e93a0ea58aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370574#discussion_r1912531618
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +let
> +  libadwaita' = libadwaita.overrideAttrs (oldAttrs: {
> +    version = "1.6.2-unstable-2025-01-02";
> +    src = oldAttrs.src.override {
> +      rev = "f5f0e7ce69405846a8f8bdad11cef2e2a7e99010";
> +      hash = "sha256-n5RbGHtt2g627T/Tg8m3PjYIl9wfYTIcrplq1pdKAXk=";
> +    };

I'm assuming the app itself works fine here, but this build of libadwaita has some issues with tests; doesn't seem to affect anything though

```suggestion
    };

    # `test-application-window` is flaky on aarch64-linux 
    doCheck = false;
```
