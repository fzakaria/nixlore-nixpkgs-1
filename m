From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 02:10:22 +0000
Message-ID: <277394.rc1437949901@nixpkgs.nixlore.dev>
In-Reply-To: <277394.patch.32e7476d0207@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.patch.32e7476d0207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437949901
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = [ commandlines ];
> +
> +  nativeCheckInputs = [ unittestCheckHook pexpect naked ];
> +
> +  preCheck = "cd tests";
> +
> +  passthru.updateScript = nix-update-script {};
> +

```suggestion
```
There is no need to pass a simple `nix-update-script` since the python package has a default updateScript.
https://github.com/NixOS/nixpkgs/blob/344705ea5d1a24d909ed9b0f6fcfd6b4d10bb356/pkgs/development/interpreters/python/mk-python-derivation.nix#L300-L302
