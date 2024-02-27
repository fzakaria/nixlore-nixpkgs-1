From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-unseal: init at 0.5.1
Date: Tue, 27 Feb 2024 11:07:12 +0000
Message-ID: <289855.rc1504052569@nixpkgs.nixlore.dev>
In-Reply-To: <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
References: <289855@nixpkgs.nixlore.dev> <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289855#discussion_r1504052569
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vault-unseal/package.nix b/pkgs/by-name/va/vault-unseal/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/lrstanley/vault-unseal/releases/tag/v${version}";
> +    description = "Auto-unseal utility for Hashicorp Vault";
> +    homepage = "https://github.com/lrstanley/vault-unseal";
> +    license = licenses.mit;
> +    mainProgram = "vault-unseal";
> +    maintainers = with maintainers; [ mjm ];
> +  };

```suggestion
  meta ={
    changelog = "https://github.com/lrstanley/vault-unseal/releases/tag/v${version}";
    description = "Auto-unseal utility for Hashicorp Vault";
    homepage = "https://github.com/lrstanley/vault-unseal";
    license = lib.licenses.mit;
    mainProgram = "vault-unseal";
    maintainers = with lib.maintainers; [ mjm ];
  };
```

Minor nit otherwise LGTM
