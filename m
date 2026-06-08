From: "T3sT3ro" <T3sT3ro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kas: No such file or directory: 'git'
Date: Mon, 08 Jun 2026 09:37:55 +0000
Message-ID: <383907.c4647415790@nixpkgs.nixlore.dev>
In-Reply-To: <383907@nixpkgs.nixlore.dev>
References: <383907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383907#issuecomment-4647415790
X-GitHub-Login: T3sT3ro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it currently stands, kas is unusable in dev shell. Required tooling (make, rpcgen and others) cannot be found, because KAS seems to enter it's own shell and ignore normal PATH,  instead realying on hardcoded bin/sbin locations. Specifically:
```
2026-06-08 11:42:18 - INFO     - /.../firmware/.build$ /.../firmware/.repos/bitbake/bin/bitbake -c populate_sdk ds-image
ERROR: The following required tools (as specified by HOSTTOOLS) appear to be unavailable in PATH, please install them in order to proceed:
  chrpath cpp diffstat g++ gcc make patch pzstd rpcgen unzstd zstd
```

Since we are using SElinux in a VM due to some other constraints (rootless, LDAP, podman, no docker) we can't really use kas-container.

I can try mashing up both PATHs (from kas shell and from nix dev shell), but it's gonna be a dumb solution that doesn't scale well. I feel like this could be solved in either original kas repo (so they don't depend on hardcoded paths and look into PATH) or here? I am not sure, still learning nix, kas and yocto. I am a bit stuck now — forsake nix altogether if it can't be used with those tools reliably on CI?
