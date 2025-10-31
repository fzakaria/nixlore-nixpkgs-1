From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rolesum: init at 1.5.6
Date: Fri, 31 Oct 2025 13:40:09 +0000
Message-ID: <409710.rc2481465577@nixpkgs.nixlore.dev>
In-Reply-To: <409710.patch.3a6c15cae3b6@nixpkgs.nixlore.dev>
References: <409710@nixpkgs.nixlore.dev> <409710.patch.3a6c15cae3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409710#discussion_r2481465577
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rolesum/package.nix b/pkgs/by-name/ku/kubectl-rolesum/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = {
> +    description = "Summarize Kubernetes RBAC roles for the specified subjects";
> +    mainProgram = "kubectl-rolesum";
> +    homepage = "https://github.com/Ladicle/kubectl-rolesum";
> +    changelog = "https://github.com/Ladicle/kubectl-rolesum/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.tboerger ];

**suggestion (non-blocking)**:

https://github.com/Ladicle/kubectl-rolesum/blob/v1.5.6/.goreleaser.yml#L12-L15


I suggest adding `meta.platforms`.

For example:

```suggestion
    maintainers = [ lib.maintainers.tboerger ];
    platforms = with lib.platforms; unix ++ windows;
```
