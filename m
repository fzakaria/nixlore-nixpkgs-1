From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sun, 16 Jun 2024 07:48:15 +0000
Message-ID: <316731.rc1641663148@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1641263954@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1641263954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1641663148
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  doCheck = false;
> +
> +  postInstall = ''
> +    makeWrapper ${coreutils}/bin/coreutils $out/bin/coreutils
> +    makeWrapper ${kubectl}/bin/kubectl $out/bin/kubectl
> +    makeWrapper ${eksctl}/bin/eksctl $out/bin/eksctl
> +    makeWrapper ${kind}/bin/kind $out/bin/kind
> +    makeWrapper ${k3sup}/bin/k3sup $out/bin/k3sup

Hello @h7x4. I did my tests and here is the outcome.

I've builded a shell with the following `default.nix`:
```nix
{ pkgs ? import <nixpkgs> {}, 
  version ? ""
}:
let  
  nuv = pkgs.callPackage ./nuv.nix {}; 
in
pkgs.mkShell {
  buildInputs = [
    nuv
    pkgs.which
    pkgs.curl
    pkgs.openssh
  ];
}
```
Curl and openssh are requirements for nuv to run.
So i've which and nuv commands. Started it with --pure.
```bash
bruno:tmp.BwyxQT05Mi/ $ nix-shell --pure default.nix                                                                  [9:19:41]

[nix-shell:/run/user/1000/tmp.BwyxQT05Mi]$ which nuv
/nix/store/8f22dwscgdsdji3sv1i5n7ap52mkwg9v-nuv-3.0.1-beta.2405062139/bin/nuv

[nix-shell:/run/user/1000/tmp.BwyxQT05Mi]$ strings /nix/store/8f22dwscgdsdji3sv1i5n7ap52mkwg9v-nuv-3.0.1-beta.2405062139/bin/nuv
#! /nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash -e
export NUV_BIN='/nix/store/96rn7wbpa5gv85wlxbb3wz4assbznp8m-nuv-bin/bin'
exec -a "$0" "/nix/store/8f22dwscgdsdji3sv1i5n7ap52mkwg9v-nuv-3.0.1-beta.2405062139/bin/.nuv-wrapped"  "$@" 
```
The nuv command is wrapped and the NUV_BIN path have been set: all fine so far :)

Now if i list the content of the NUV_BIN folder there are all the symlinks we expect:
```bash
[nix-shell:/run/user/1000/tmp.BwyxQT05Mi]$ ls -lah /nix/store/96rn7wbpa5gv85wlxbb3wz4assbznp8m-nuv-bin/bin | grep nix
lrwxrwxrwx 1 root root   75 Jan  1  1970 .k3sup-wrapped -> /nix/store/c32c2fri7wgjv06iv5kydv42nl4ili41-k3sup-0.13.5/bin/.k3sup-wrapped
lrwxrwxrwx 1 root root   71 Jan  1  1970 coreutils -> /nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5/bin/coreutils
lrwxrwxrwx 1 root root   69 Jan  1  1970 eksctl -> /nix/store/y67k1mj8fh7i4x2ra0dl6i38jazqyi1d-eksctl-0.179.0/bin/eksctl
lrwxrwxrwx 1 root root   66 Jan  1  1970 k3sup -> /nix/store/c32c2fri7wgjv06iv5kydv42nl4ili41-k3sup-0.13.5/bin/k3sup
lrwxrwxrwx 1 root root   64 Jan  1  1970 kind -> /nix/store/8if8dwbvyalf0cfk0vkaysvcmkva9syh-kind-0.23.0/bin/kind
lrwxrwxrwx 1 root root   70 Jan  1  1970 kubectl -> /nix/store/05k95p72niq1gh39gv1g9n0ivsgl4hiy-kubectl-1.30.1/bin/kubectl
```
The nuv command seems to find kubectl and the other commands in it's NUV_BIN path:
```bash
[nix-shell:/run/user/1000/tmp.BwyxQT05Mi]$ nuv util kubectl help
kubectl controls the Kubernetes cluster manager.

 Find more information at: https://kubernetes.io/docs/reference/kubectl/
[...]
```
It seems to work correctly. I need to ask @sciabarracom if there are other implications with this before proceed with the solution.
