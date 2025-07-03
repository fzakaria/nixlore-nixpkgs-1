From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotlsaflare: init at 2.7.2
Date: Thu, 03 Jul 2025 23:08:14 +0000
Message-ID: <389882.rc2183905666@nixpkgs.nixlore.dev>
In-Reply-To: <389882.patch.6546f7fc5ca6@nixpkgs.nixlore.dev>
References: <389882@nixpkgs.nixlore.dev> <389882.patch.6546f7fc5ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389882#discussion_r2183905666
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotlsaflare/package.nix b/pkgs/by-name/go/gotlsaflare/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = with lib; {
> +    description = "Update TLSA DANE records on cloudflare from x509 certificates";
> +    mainProgram = "gotlsaflare";
> +    homepage = "https://github.com/Stenstromen/gotlsaflare";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ szlend ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Update TLSA DANE records on cloudflare from x509 certificates";
    homepage = "https://github.com/Stenstromen/gotlsaflare";
    changelog = "https://github.com/Stenstromen/gotlsaflare/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ szlend ];
    mainProgram = "gotlsaflare";
  };
```
