From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Sun, 08 Dec 2024 02:32:01 +0000
Message-ID: <353616.rc1874599427@nixpkgs.nixlore.dev>
In-Reply-To: <353616.patch.03138ec3a960@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.patch.03138ec3a960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1874599427
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fusion/package.nix b/pkgs/by-name/fu/fusion/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp -r ${frontend} frontend/build
> +  '';
> +
> +  postInstall = ''
> +    mv $out/bin/server $out/bin/fusion
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru = {
    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
      inherit (nixosTests) fusion;
    };

    updateScript = nix-update-script { };
  };
```
This will make sure OfBorg runs the NixOS test for every PR
