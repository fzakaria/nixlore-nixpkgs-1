From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: init at 0.9.3
Date: Tue, 15 Apr 2025 09:56:18 +0000
Message-ID: <398797.rc2044146126@nixpkgs.nixlore.dev>
In-Reply-To: <398797.patch.b7e9eb8362d8@nixpkgs.nixlore.dev>
References: <398797@nixpkgs.nixlore.dev> <398797.patch.b7e9eb8362d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398797#discussion_r2044146126
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph
> +  '';
> +
> +  meta = {
> +    description = "Krew plugin to run kubectl commands with rook-ceph";
> +    mainProgram = "rook-ceph";
> +    homepage = "https://github.com/rook/kubectl-rook-ceph";
> +    changelog = "https://github.com/rook/kubectl-rook-ceph/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/rook/kubectl-rook-ceph/releases/tag/v${finalAttrs.version}";
```
