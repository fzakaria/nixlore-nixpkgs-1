From: "yaleman" <yaleman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: fix build for rust v1.75
Date: Mon, 15 Jan 2024 04:33:10 +0000
Message-ID: <281023.rc1451920333@nixpkgs.nixlore.dev>
In-Reply-To: <281023.patch.6a0afae6c206@nixpkgs.nixlore.dev>
References: <281023@nixpkgs.nixlore.dev> <281023.patch.6a0afae6c206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281023#discussion_r1451920333
X-GitHub-Login: yaleman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/0001-fix-warnings-for-rust-v1.75.patch b/pkgs/servers/kanidm/0001-fix-warnings-for-rust-v1.75.patch
> @@ -0,0 +1,81 @@
> [...]
> +index ef13192b9..27e3321a8 100644
> +--- a/unix_integration/nss_kanidm/src/lib.rs
> ++++ b/unix_integration/nss_kanidm/src/lib.rs
> +@@ -20,5 +20,4 @@ extern crate lazy_static;
> + #[cfg(target_family = "unix")]
> + mod implementation;
> +
> +-#[cfg(target_family = "unix")]

Removing these lines effectively stops the module from doing *anything*! It's the whole implementation 😄
