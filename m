From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.22
Date: Mon, 04 Mar 2024 05:49:05 +0000
Message-ID: <290212.rc1510616953@nixpkgs.nixlore.dev>
In-Reply-To: <290212.rc1497137234@nixpkgs.nixlore.dev>
References: <290212@nixpkgs.nixlore.dev> <290212.rc1497137234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290212#discussion_r1510616953
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25753,9 +25753,9 @@ with pkgs;
>    ### DEVELOPMENT / GO
>  
>    # the unversioned attributes should always point to the same go version
> -  go = go_1_21;
> -  buildGoModule = buildGo121Module;
> -  buildGoPackage = buildGo121Package;
> +  go = go_1_22;

This repository: https://github.com/sumnerevans/nixpkgs-290212 is proof that this affects gopls. The repository has a flake and a very basic Go project with an error that should be detected by gopls. If you clone the repository, and then run the following (paths redacted):

```
$ nix develop

[...]$ which gopls
/nix/store/sa9fczlr6rcip8inlb9z6l3hd2hy9gs2-gopls-0.15.1/bin/gopls

[...]$ cat go.mod
module 290212

go 1.22

[...]$ gopls check main.go
Log: Loading packages...
Info: Finished loading packages.
Log: Running...
Info: completed

[...]$ vim go.mod

[...]$ cat go.mod
module 290212

go 1.21

[...]$ gopls check main.go
Log: Loading packages...
Info: Finished loading packages.
Log: Running...
Info: completed
.../main.go:4:6-7: x declared and not used

[...]$
```

You can see that in the first case (when the `go.mod` specifies 1.22) no errors are shown, but when I changed it to 1.21 in the `go.mod`, it returns an error.

However, if I run gopls installed via `go install golang.org/x/tools/gopls@latest`, then I get the the `x declared and not used` error when 1.22 is specified in `go.mod`.
