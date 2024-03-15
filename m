From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] go_1_20: remove; unpin depending packages, fix or mark broken
Date: Fri, 15 Mar 2024 12:39:06 +0000
Message-ID: <295077.rc1526230133@nixpkgs.nixlore.dev>
In-Reply-To: <295077.patch.28e94c518b70@nixpkgs.nixlore.dev>
References: <295077@nixpkgs.nixlore.dev> <295077.patch.28e94c518b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295077#discussion_r1526230133
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32581,17 +32555,9 @@ with pkgs;
> [...]
> -  inherit (callPackage ../applications/networking/cluster/k3s {
> -    buildGoModule = buildGo120Module;
> -  }) k3s_1_26 k3s_1_27 k3s_1_28;
> -  inherit (callPackage ../applications/networking/cluster/k3s { }) k3s_1_29;
> -
> +  k3s_1_24 = callPackage ../applications/networking/cluster/k3s/1_24 { };
> +  k3s_1_25 = callPackage ../applications/networking/cluster/k3s/1_25 { };
> +  inherit (callPackage ../applications/networking/cluster/k3s { }) k3s_1_29 k3s_1_26 k3s_1_27 k3s_1_28;

```suggestion
  inherit (callPackage ../applications/networking/cluster/k3s {
    buildGoModule = buildGo121Module;
  }) k3s_1_26 k3s_1_27 k3s_1_28 k3s_1_29;
```

k3s_1_24, k3s_1_25 is removed. Consider rebasing.

Please keep the pin for go compiler version. Because K3s uses the go compiler version from `go.mod`. [1](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/builder.nix#L189) Current K3s versions are built with buildGo121Module.
If the nixpkgs bump of go compiler happens first. It shouldn't get out of sync.

Removing go 1.20 compiler is fine.
