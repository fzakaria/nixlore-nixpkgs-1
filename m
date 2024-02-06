From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tor: disabled tests on aarch32
Date: Tue, 06 Feb 2024 19:32:48 +0000
Message-ID: <286792.rc1480442081@nixpkgs.nixlore.dev>
In-Reply-To: <286792.rc1480437389@nixpkgs.nixlore.dev>
References: <286792@nixpkgs.nixlore.dev> <286792.rc1480437389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286792#discussion_r1480442081
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
> @@ -77,7 +77,30 @@ stdenv.mkDerivation rec {
> [...]
> +  # sandbox/chown_filename: [forking] Feb 06 17:43:14.561 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
> +  #   FAIL src/test/test_sandbox.c:208: assert(rc OP_EQ -1): 0 vs -1
> +  #   [chown_filename FAILED]
> +  # sandbox/rename_filename: [forking] Feb 06 17:43:14.629 [err] install_syscall_filter(): Bug: (Sandbox) failed to load: -125 (Operation canceled)! Are you sure that your kernel has seccomp2 support? The sandbox won't work without it. (on Tor 0.4.8.10 )
> +  #   FAIL src/test/test_sandbox.c:228: assert(rc OP_EQ -1): 0 vs -1
> +  #   [rename_filename FAILED]
> +
> +  doCheck = !(stdenv.isDarwin && stdenv.isAarch64) && !stdenv.isAarch32;

Yes, I tried on Linux Aarch32. The resulting binary works fine. (I had it running for several days).
I'll apply your suggestion shortly.
@prusnak do you think I should also report upstream that the test fails under Darwin Aarch64 and Linux Aarch32 ?
