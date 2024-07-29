From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlto: 0.0.28 -> 0.0.29
Date: Mon, 29 Jul 2024 21:15:39 +0000
Message-ID: <321117.rc1695973724@nixpkgs.nixlore.dev>
In-Reply-To: <321117.rc1693626830@nixpkgs.nixlore.dev>
References: <321117@nixpkgs.nixlore.dev> <321117.rc1693626830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321117#discussion_r1695973724
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -64,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # `libxml2' provides `xmllint', needed at build-time and run-time.
>    # `libxslt' provides `xsltproc', used by `xmlto' at run-time.
>    nativeBuildInputs = [
> +    autoreconfHook

I would expect `xmlto` itself to fail as well in that case. Tried to instantiate `git` and `gitFull` when merged this `PR` against `staging`. Instantiates just fine:

```
$ for system in {x86_64,aarch64}-{linux,darwin}; do nix-instantiate -A git -A gitFull --argstr system $system; done

/nix/store/nsbwv0n1hqjfmlfcivr7yrhimghxr8fm-git-2.45.2.drv
/nix/store/dybj21wa71zmv9iqn2v6zqc3xnb060cr-git-with-svn-2.45.2.drv

/nix/store/g0g8vpprs03ykd9jjdma0s575xjkdrvs-git-2.45.2.drv
/nix/store/wazdz8knx07ggyy56860xf9i3pb3k56v-git-with-svn-2.45.2.drv

/nix/store/qhjzf8qdcfshsiw6pz0r1blg34k385s5-git-2.45.2.drv
/nix/store/0dqaf7yhvqm1b57jhn4nrg21k89b59r4-git-with-svn-2.45.2.drv

/nix/store/xw734k1v52dhac1mk67psimzw415rhdp-git-2.45.2.drv
/nix/store/0ih7aa39fmw4szicr46g103l4li83a02-git-with-svn-2.45.2.drv
```

I suspect the eval failure was done against some stale state of `staging`.
