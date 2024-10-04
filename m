From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devbox: 0.13.0 -> 0.13.3
Date: Fri, 04 Oct 2024 20:46:35 +0000
Message-ID: <346260.c2394544636@nixpkgs.nixlore.dev>
In-Reply-To: <346260@nixpkgs.nixlore.dev>
References: <346260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346260#issuecomment-2394544636
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
[nix-shell:~/.cache/nixpkgs-review/pr-346260]$ results/devbox/bin/updater
panic: lstat go.jetpack.io/devbox/examples: no such file or directory

goroutine 1 [running]:
main.main()
	go.jetpack.io/devbox/testscripts/testrunner/updater/main.go:19 +0x2b
```

Looks like `subPackages = [ "cmd/devbox" ];` should be added.
