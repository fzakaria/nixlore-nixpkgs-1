From: "jake-arkinstall" <jake-arkinstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Thu, 30 Nov 2023 00:32:57 +0000
Message-ID: <269686.rc1410021842@nixpkgs.nixlore.dev>
In-Reply-To: <269686.rc1409990008@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.rc1409990008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1410021842
X-GitHub-Login: jake-arkinstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/wfview/default.nix b/pkgs/applications/radio/wfview/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "1.64";
> +  src = fetchFromGitLab {
> +    owner = "eliggett";
> +    repo = "wfview";
> +    rev = "v${version}";
> +    sha256 = "QdrCji+gktrWfJKf9+yPkmdzfXOMIh4lwG2JA8WVUT8=";
> +  };
> +  patches = [ ./remove-syscalls.patch ];

This was a fun one.

The upstream build script uses system calls to gather information about the system to bake into the build for informational purposes (calls directly to hostname, whoami, and git to grab the version). The first two violate hermeticity, and the git call assumes the build is being performed from within a git repository rather than an archive tarball.

The upstream build script also invokes /sbin/ldconfig directly to search for qcustomplot to determine how to link it, due to varying capitalisation options. In the Nix build, we already have qcustomplot on the link path and know how to link it.

The patch resolves this by removing those calls and replacing them with placeholders.

But it does highlight that a comment would be handy to explain why it's there. Additionally, I'll see if I can inject the git version in from the derivation rather than using a placeholder.
