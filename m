From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactive-resume: init at 4.4.4
Date: Mon, 30 Jun 2025 09:35:47 +0000
Message-ID: <421196.rc2174650445@nixpkgs.nixlore.dev>
In-Reply-To: <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev> <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196#discussion_r2174650445
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reactive-resume/package.nix b/pkgs/by-name/re/reactive-resume/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents "$out"
> +    cp --recursive dist/. "$out"

```suggestion
    install -T dist $out
```
