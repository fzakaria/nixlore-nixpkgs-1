From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmangler: init at 1.5-unstable-2019-07-24
Date: Sun, 03 Mar 2024 11:32:06 +0000
Message-ID: <290233.rc1510244509@nixpkgs.nixlore.dev>
In-Reply-To: <290233.patch.96bc182a2203@nixpkgs.nixlore.dev>
References: <290233@nixpkgs.nixlore.dev> <290233.patch.96bc182a2203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290233#discussion_r1510244509
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmangler/package.nix b/pkgs/by-name/rs/rsmangler/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share/rsmangler}
> +    cp rsmangler.rb $out/share/rsmangler/
> +    makeWrapper ${ruby}/bin/ruby $out/bin/rsmangler \
> +      --add-flags $out/share/rsmangler/rsmangler.rb
> +    runHook postInstall
> +  '';

```suggestion
  postInstall = ''
    install -Dm555 rsmangler.rb $out/bin/rsmangler
  '';
```
