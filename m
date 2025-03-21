From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build-nixos-manual: run on aarch64-linux too and upload the result
Date: Fri, 21 Mar 2025 19:46:06 +0000
Message-ID: <391928.rc2008233549@nixpkgs.nixlore.dev>
In-Reply-To: <391928.rc2008222881@nixpkgs.nixlore.dev>
References: <391928@nixpkgs.nixlore.dev> <391928.rc2008222881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391928#discussion_r2008233549
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
> @@ -19,7 +19,15 @@ permissions: {}
> [...]
> +      fail-fast: false
> +      matrix:
> +        system:
> +          - x86_64-linux
> +          - aarch64-linux
> +    runs-on: >-
> +      ${{ (matrix.system == 'x86_64-linux' && 'ubuntu-24.04')
> +      || (matrix.system == 'aarch64-linux' && 'ubuntu-24.04-arm') }}

> but I have never waited for the nixos-manual job ever - eval takes way longer anyway

Yeah, this will be done, by the time Eval finishes. My main goal is to get the artifacts here, if needed.

> `-A manual.aarch64-linux` - but that should also work on an x86_64 machine

welp, yup, you are correct.
