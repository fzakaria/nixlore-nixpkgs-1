From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sat, 23 Nov 2024 16:51:10 +0000
Message-ID: <358316.rc1855225727@nixpkgs.nixlore.dev>
In-Reply-To: <358316.rc1855210635@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.rc1855210635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855225727
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golds/info_module-gover.patch b/pkgs/by-name/go/golds/info_module-gover.patch
> @@ -0,0 +1,25 @@
> [...]
> + 	}
> + 	if err != nil {
> +-		return "", fmt.Errorf("failed to get Go toolchain version in GOROOT (%s)", goroot)
> ++		cmd := exec.Command("go", "env", "GOVERSION")
> ++		versionData, err = cmd.Output()
> ++		if err != nil {
> ++			return "", fmt.Errorf("failed to get Go toolchain version in GOROOT (%s)", goroot)
> ++		}

>  Is this patch only provided for Nix?

For nix only. I've tried it with archlinux and it succeeds. (go installed via pacman)
```console
# arch linux
$ cat $(go env GOROOT)/VERSION
go1.23.3
time 2024-11-06T18:46:45Z

# go from nix
$ cat $(go env GOROOT)/VERSION
cat: /nix/store/bavnchxi7v6xs077jxv7fl5rrqc3y87w-go-1.23.3/share/go/VERSION: No such file or directory

$ go env GOVERSION
go1.23.3
```
The go package has no `<goroot>/VERSION` file in the build. Maybe it was removed for reproducibility?

But `go env GOVERSION` reports the same thing as goroot/VERSION.

> Don't we need to send it upstream and wait for it?

If it works outside nix I don't think it is a necessary change from upstream point of view.
