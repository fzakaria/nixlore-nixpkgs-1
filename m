From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mymake: init at 2.3.6
Date: Mon, 07 Apr 2025 16:07:05 +0000
Message-ID: <396582.rc2031571632@nixpkgs.nixlore.dev>
In-Reply-To: <396582.patch.e8f196e4f04e@nixpkgs.nixlore.dev>
References: <396582@nixpkgs.nixlore.dev> <396582.patch.e8f196e4f04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396582#discussion_r2031571632
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mymake/package.nix b/pkgs/by-name/my/mymake/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp mm $out/bin

```suggestion
    install -Dm755 mm $out/bin/mm
```
Using install looks nicer, and makes sure permissions are setup correctly. It's another pattern imo should be used more than it is. @awwpotato do you have any feelings on this?

This is also not blocking, and is your choice nobbele
