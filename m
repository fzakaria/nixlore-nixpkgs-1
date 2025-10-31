From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rolesum: init at 1.5.6
Date: Fri, 31 Oct 2025 13:56:17 +0000
Message-ID: <409710.rc2481516905@nixpkgs.nixlore.dev>
In-Reply-To: <409710.patch.3a6c15cae3b6@nixpkgs.nixlore.dev>
References: <409710@nixpkgs.nixlore.dev> <409710.patch.3a6c15cae3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409710#discussion_r2481516905
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rolesum/package.nix b/pkgs/by-name/ku/kubectl-rolesum/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "Ladicle";
> +    repo = "kubectl-rolesum";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Nj4LyAruyDyX9NR0bTQzuAaLPBZNLeVWilobGlHop/o=";
> +  };
> +
> +  vendorHash = "sha256-nt/GOG4kdUrmOsMnFs6fNwiBZDVXoa7OdwnZsD2cPy8=";
> +

**question (non-blocking)**:

Was this intentional to omit `env.CGO_ENABLED = 0;`?
Upstream sets `0`: https://github.com/Ladicle/kubectl-rolesum/blob/v1.5.6/.goreleaser.yml#L6

https://github.com/NixOS/nixpkgs/blob/312a22c734c18ba4575a5bf5ff7a694f6eaaac2a/doc/languages-frameworks/go.section.md?plain=1#L278
