From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Thu, 06 Mar 2025 02:35:20 +0000
Message-ID: <344687.rc1982592679@nixpkgs.nixlore.dev>
In-Reply-To: <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1982592679
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --add-flags "-jar $src"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {
> +    info = nixosTests.lavalink;
> +  };

```suggestion
  passthru.tests = {
    inherit (nixosTests) lavalink;
  };
```

nit pick
