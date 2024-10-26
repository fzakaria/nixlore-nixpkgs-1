From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Sat, 26 Oct 2024 10:35:53 +0000
Message-ID: <346680.rc1817771022@nixpkgs.nixlore.dev>
In-Reply-To: <346680.patch.65648a8f164e@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.patch.65648a8f164e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1817771022
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  passthru.tests = {
> +    inherit (nixosTests) fcitx5;
> +  };

Not really sure what the canonical way to solve the ofborg error would be. Maybe something like this?

```suggestion
  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
    inherit (nixosTests) fcitx5;
  };
```
