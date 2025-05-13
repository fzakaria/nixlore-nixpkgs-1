From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argocd: 2.14.10 -> 2.14.11
Date: Tue, 13 May 2025 21:40:28 +0000
Message-ID: <402029.rc2087675350@nixpkgs.nixlore.dev>
In-Reply-To: <402029.rc2072566783@nixpkgs.nixlore.dev>
References: <402029@nixpkgs.nixlore.dev> <402029.rc2072566783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402029#discussion_r2087675350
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

yep that seem to have done it, thank you very much @pbsds 
```nix
{
  "client": {
    "Version": "v2.14.10",
    "BuildDate": "unknown",
    "GitCommit": "v2.14.10",
    "GitTag": "v2.14.10",
    "GitTreeState": "clean",
    "GoVersion": "go1.24.2",
    "Compiler": "gc",
    "Platform": "linux/amd64",
    "KubectlVersion": "v0.31.2",
    "ExtraBuildInfo": ""
  }
}
```
