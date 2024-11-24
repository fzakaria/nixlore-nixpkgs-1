From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sun, 24 Nov 2024 01:09:47 +0000
Message-ID: <358316.rc1855322027@nixpkgs.nixlore.dev>
In-Reply-To: <358316.rc1855210635@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.rc1855210635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855322027
X-GitHub-Login: kachick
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

1. go introduced distpack https://github.com/golang/go/commit/1635205a72d26721af54f01ccbab8e0b51ded3a9, [it ensures GOROOT/VERSION](https://github.com/golang/go/blob/b68f8ca89a2fb6b33d1e78fadc33d1c35693f6b8/src/cmd/distpack/test.go#L43)
2. nixpkgs introduced it https://github.com/NixOS/nixpkgs/pull/254497
3. nixpkgs reverted it in https://github.com/NixOS/nixpkgs/pull/256588
4. nixpkgs have revised PR for that https://github.com/NixOS/nixpkgs/pull/256505 with draft state
