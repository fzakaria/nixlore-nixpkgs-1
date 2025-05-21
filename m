From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {k3s,nixos/kubernetes}: use util-linux.withPatches
Date: Wed, 21 May 2025 09:43:25 +0000
Message-ID: <409332.rc2099848768@nixpkgs.nixlore.dev>
In-Reply-To: <409332.patch.e14de8583028@nixpkgs.nixlore.dev>
References: <409332@nixpkgs.nixlore.dev> <409332.patch.e14de8583028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409332#discussion_r2099848768
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -336,7 +336,10 @@ in
>            [
>              gitMinimal
>              openssh
> -            util-linux
> +            # TODO (#409339): remove this patch. We had to add it to avoid a mass rebuild
> +            # for the 25.05 release. Once the staging cycle referenced in the above PR completes,
> +            # switch back to plain util-linux.
> +            util-linux.withPatches

Wasn't sure whether to switch this to minimal (there is gitMinimal, above). I guess it could make sense, but I'm also afraid of breaking kubernetes somehow by doing that, and we can now build a patched util-linux (not minimal) without rebuilding the world anyway.
