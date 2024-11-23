From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sat, 23 Nov 2024 15:16:41 +0000
Message-ID: <358316.rc1855210635@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.daec649173fa@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.daec649173fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1855210635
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

I don't have confidence in whether these patches are reasonable or not.
Is this patch only provided for Nix?
Don't we need to send it upstream and wait for it?
