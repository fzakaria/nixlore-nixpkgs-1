From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchbase-shell: init at 1.0.0
Date: Mon, 14 Oct 2024 14:31:22 +0000
Message-ID: <347727.rc1799623401@nixpkgs.nixlore.dev>
In-Reply-To: <347727.patch.58d3118e612e@nixpkgs.nixlore.dev>
References: <347727@nixpkgs.nixlore.dev> <347727.patch.58d3118e612e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347727#discussion_r1799623401
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/couchbase-shell/package.nix b/pkgs/by-name/co/couchbase-shell/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    homepage = "https://couchbase.sh/";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ petrkozorezov ];
> +    mainProgram = "cbsh";
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-darwin"
> +    ];

Seems to work fine on aarch64-linux as well, presumably it works on linux & darwin on any architecture.
```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
