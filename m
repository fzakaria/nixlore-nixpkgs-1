From: "zincentimeter" <zincentimeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: apply patch for CVE-2025-40909
Date: Sat, 21 Jun 2025 10:07:04 +0000
Message-ID: <412233.rc2159996151@nixpkgs.nixlore.dev>
In-Reply-To: <412233.patch.88c1caa7d016@nixpkgs.nixlore.dev>
References: <412233@nixpkgs.nixlore.dev> <412233.patch.88c1caa7d016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412233#discussion_r2159996151
X-GitHub-Login: zincentimeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/CVE-2025-40909.patch b/pkgs/development/interpreters/perl/CVE-2025-40909.patch
> @@ -0,0 +1,408 @@
> [...]
> +index 47ad5c37e3fd..365e4c4f9671 100644
> +--- a/Cross/config.sh-arm-linux-n770
> ++++ b/Cross/config.sh-arm-linux-n770
> +@@ -211,6 +211,7 @@ d_fd_macros='define'
> + d_fd_set='define'
> + d_fdclose='undef'
> + d_fdim='undef'
> ++d_fdopendir=undef

Hi. I believe this line should have `'` quotation mark aroung `undef`. This cause cross-compilation not working. Can you fix that?
