From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Tue, 23 Apr 2024 08:54:07 +0000
Message-ID: <306125.rc1575895200@nixpkgs.nixlore.dev>
In-Reply-To: <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.patch.3cbfe5c47b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1575895200
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  postConfigure = ''
> +    GH_BUILD_VERSION="${version}" \
> +      GH_BUILD_TAG="v${version}" \
> +      go generate -mod=vendor ./...
> +  '';
> +
> +  postInstall = ''
> +    mv "$out/bin/cli" "$out/bin/githooks-cli"

```suggestion
    install -Dm755 $out/bin/cli $out/bin/githooks-cli
```
