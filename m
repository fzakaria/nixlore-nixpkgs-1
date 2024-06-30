From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sun, 30 Jun 2024 10:48:59 +0000
Message-ID: <307123.rc1660152481@nixpkgs.nixlore.dev>
In-Reply-To: <307123.patch.3ac2687c4867@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.patch.3ac2687c4867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1660152481
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/shiori/default.nix b/pkgs/servers/web-apps/shiori/default.nix
> @@ -1,29 +1,35 @@
> [...]
> +    sha256 = "sha256-5+hTtvBnj3Nh5HitReVkLift9LTiMYVuuYx5EirN0SA=";
>    };
>  
> -  passthru.tests = {
> -    smoke-test = nixosTests.shiori;
> -  };
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

This doesn't cross compile otherwise:

```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
```
