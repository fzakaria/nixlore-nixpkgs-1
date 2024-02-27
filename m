From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-unseal: init at 0.5.1
Date: Tue, 27 Feb 2024 11:08:05 +0000
Message-ID: <289855.rc1504053594@nixpkgs.nixlore.dev>
In-Reply-To: <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
References: <289855@nixpkgs.nixlore.dev> <289855.patch.dce1f4888be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289855#discussion_r1504053594
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vault-unseal/package.nix b/pkgs/by-name/va/vault-unseal/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lrstanley";
> +    repo = "vault-unseal";
> +    rev = "v${version}";
> +    hash = "sha256-vjU4080uCId/73F7CJKDtk9b1siCPIZOaSczKMNf0LE=";
> +  };

```suggestion
let
	version = "0.5.1";
in
buildGoModule {
  pname = "vault-unseal";

  src = fetchFromGitHub {
    owner = "lrstanley";
    repo = "vault-unseal";
    rev = "v${version}";
    hash = "sha256-vjU4080uCId/73F7CJKDtk9b1siCPIZOaSczKMNf0LE=";
  };
```

Can we drop the `rec`?
