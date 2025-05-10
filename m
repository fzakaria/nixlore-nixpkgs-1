From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argocd: 2.14.10 -> 2.14.11
Date: Sat, 10 May 2025 23:58:56 +0000
Message-ID: <402029.rc2083346851@nixpkgs.nixlore.dev>
In-Reply-To: <402029.rc2072566783@nixpkgs.nixlore.dev>
References: <402029@nixpkgs.nixlore.dev> <402029.rc2072566783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402029#discussion_r2083346851
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -27,6 +28,7 @@ buildGoModule rec {
>    ldflags =
>      let
>        package_url = "github.com/argoproj/argo-cd/v2/common";
> +      kubectl_version = builtins.getEnv "KUBECTL_VERSION";

having something like this
```nix
  ldflags =
    let
      packageUrl = "github.com/argoproj/argo-cd/v2/common";
    in
    [
      "-s"
      "-w"
      "-X ${packageUrl}.version=${version}"
      "-X ${packageUrl}.buildDate=unknown"
      "-X ${packageUrl}.gitCommit=${src.rev}"
      "-X ${packageUrl}.gitTag=${src.rev}"
      "-X ${packageUrl}.gitTreeState=clean"
      "-X ${packageUrl}.kubectlVersion=$KUBECTL_VERSION"
    ];

```
