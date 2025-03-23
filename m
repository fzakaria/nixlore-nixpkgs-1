From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixos-v2: fix upload action
Date: Sun, 23 Mar 2025 12:17:25 +0000
Message-ID: <392360.rc2009098605@nixpkgs.nixlore.dev>
In-Reply-To: <392360.patch.656080f01ef9@nixpkgs.nixlore.dev>
References: <392360@nixpkgs.nixlore.dev> <392360.patch.656080f01ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392360#discussion_r2009098605
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
> @@ -42,9 +42,16 @@ jobs:
> [...]
> +          path: result-x86_64-linux
> +          if-no-files-found: error
> +
> +      - name: Upload NixOS manual for aarch64
> +        uses: actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1 # v4.6.1
> +        with:
> +          name: nixos-manual-aarch64-linux
> +          path: result-aarch64-linux

Wish we had a for loop for github action steps (DRY) :)

LGTM
