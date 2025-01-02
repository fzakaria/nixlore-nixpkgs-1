From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages.copilot: bump and fix
Date: Thu, 02 Jan 2025 17:39:08 +0000
Message-ID: <370235.rc1901110146@nixpkgs.nixlore.dev>
In-Reply-To: <370235.patch.9dd2f25c2b1e@nixpkgs.nixlore.dev>
References: <370235@nixpkgs.nixlore.dev> <370235.patch.9dd2f25c2b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370235#discussion_r1901110146
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
> @@ -7,20 +7,42 @@
> [...]
>  
> +  patches = [ ./specify-copilot-install-dir.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace copilot.el \
> +      --subst-var-by copilot-node-server '"${specific-copilot-node-server}"'
> +  '';
> +

```suggestion
  patches = [
    (replaceVars ./specify-copilot-install-dir.patch {
      copilot-node-server = specific-copilot-node-server;
    })
  ];
```

replaceVars provides some basic checks.
