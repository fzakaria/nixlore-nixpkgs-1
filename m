From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] braa: init at 0.82
Date: Thu, 02 Nov 2023 21:34:01 +0000
Message-ID: <265083.rc1380804439@nixpkgs.nixlore.dev>
In-Reply-To: <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
References: <265083@nixpkgs.nixlore.dev> <265083.patch.3843bb6617b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265083#discussion_r1380804439
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/braa/package.nix b/pkgs/by-name/br/braa/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "d650d34cdf30fcbbbbf4e4f11c8f5d51fd5caa3cca58d620fa1d978b8c18919c";
> +  };
> +
> +  buildInputs = [zlib];
> +
> +  installPhase = ''
> +    install -Dm755 braa $out/bin/braa
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 braa $out/bin/braa
    runHook postInstall
  '';
```
