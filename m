From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sun, 24 Nov 2024 04:16:50 +0000
Message-ID: <358316.rc1855351530@nixpkgs.nixlore.dev>
In-Reply-To: <358316.rc1855210635@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.rc1855210635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855351530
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

Added a comment for the reason behind this patch.
