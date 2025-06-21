From: "zincentimeter" <zincentimeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: apply patch for CVE-2025-40909
Date: Sat, 21 Jun 2025 15:59:41 +0000
Message-ID: <412233.rc2160072171@nixpkgs.nixlore.dev>
In-Reply-To: <412233.rc2159996387@nixpkgs.nixlore.dev>
References: <412233@nixpkgs.nixlore.dev> <412233.rc2159996387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412233#discussion_r2160072171
X-GitHub-Login: zincentimeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/CVE-2025-40909.patch b/pkgs/development/interpreters/perl/CVE-2025-40909.patch
> @@ -0,0 +1,408 @@
> [...]
> +index bfa0b00d5f0f..9e056539198b 100644
> +--- a/Cross/config.sh-arm-linux
> ++++ b/Cross/config.sh-arm-linux
> +@@ -212,6 +212,7 @@ d_fd_macros='define'
> + d_fd_set='define'
> + d_fdclose='undef'
> + d_fdim='undef'
> ++d_fdopendir=undef

But the package still won't work for cross compile aarch64 after apply this patch. I eventually substitute the broken ,`# HAS_FDOPENDIR` to `#unset HAS_FDOPENDIR` in `xconfig.h` and `config.h` before buildphase. May be the problem is more complicated.
