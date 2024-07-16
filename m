From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appflowy: add support for darwin, modernize package and format using nixfmt
Date: Tue, 16 Jul 2024 14:46:31 +0000
Message-ID: <327491.rc1679553948@nixpkgs.nixlore.dev>
In-Reply-To: <327491.rc1678836047@nixpkgs.nixlore.dev>
References: <327491@nixpkgs.nixlore.dev> <327491.rc1678836047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327491#discussion_r1679553948
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -1,31 +1,49 @@
> [...]
> +        urlSuffix = "linux-x86_64.tar.gz";
> +        hash = "sha256-u8Y676sBLDI57z7Zpe72ELaibe83EFwB0oq+ondRIcU=";
> +      };
> +      x86_64-darwin = {
> +        urlSuffix = "macos-universal.zip";
> +        hash = "sha256-muTmxNm3dFDeBzYyZZD1GiaHYuy427tqhxz2bL3Umis=";
> +      };
> +      aarch64-darwin = {

my bad, did not think about that.

changing dist to a recursive attrset (`rec`) should make it possible to set `aarch64-darwin = x86_64-darwin;`
