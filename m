From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minion: init at 3.0.12
Date: Thu, 31 Oct 2024 09:28:48 +0000
Message-ID: <350303.rc1824142318@nixpkgs.nixlore.dev>
In-Reply-To: <350303.patch.1f24e9b5f5ac@nixpkgs.nixlore.dev>
References: <350303@nixpkgs.nixlore.dev> <350303.patch.1f24e9b5f5ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350303#discussion_r1824142318
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  makeBinaryWrapper,
> +}:
> +
> +let
> +  openjfx = openjfx21.override { withWebKit = true; };
> +  openjdk = openjdk21.override {
> +    enableJavaFX = true;
> +    inherit openjfx;

The JDK derivation was changed recently, and the override doesn't eval anymore.
```suggestion
    openjfx_jdk = openjfx;
```
