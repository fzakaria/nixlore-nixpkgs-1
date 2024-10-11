From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: fix build on Darwin
Date: Fri, 11 Oct 2024 01:11:16 +0000
Message-ID: <346967.rc1796288458@nixpkgs.nixlore.dev>
In-Reply-To: <346967.patch.718741995339@nixpkgs.nixlore.dev>
References: <346967@nixpkgs.nixlore.dev> <346967.patch.718741995339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346967#discussion_r1796288458
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -34,13 +37,33 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch2 {
> +      url = "https://github.com/rpm-software-management/rpm/commit/f07875392a09228b1a25c1763a50bbbd0f6798c2.diff?full_index=1";
> +      hash = "sha256-DLpzMApRCgI9zqheglFtqL8E1vq9X/aQa0HMnIAQgk8=";
> +    })
> +    (fetchpatch2 {
> +      url = "https://github.com/rpm-software-management/rpm/commit/b2e67642fd8cb64d8cb1cca9e759396c1c10807d.diff?full_index=1";
> +      hash = "sha256-q3fIBfiUJVmw6Vi2/Bo/zX6/cqTM7aFnskKfMVK3DlU=";
> +    })

This PR was also rebased for merge and is in 4.20.
