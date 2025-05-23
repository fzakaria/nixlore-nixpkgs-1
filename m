From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Fri, 23 May 2025 15:15:47 +0000
Message-ID: <409244.rc2104811524@nixpkgs.nixlore.dev>
In-Reply-To: <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2104811524
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  sourceRoot = "${src.name}/pymupdf4llm";
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ pymupdf ];
> +
> +  checkPhase = ''
> +    python3 - <<'EOF'

```suggestion
  checkPhase = ''
    runHook preCheck

    python3 - <<'EOF'
```
Could you add the `runHook` when overriding the default phase? This would help downstream users who want to run `preCheck` and/or `postCheck` phases.
Reference: https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases
