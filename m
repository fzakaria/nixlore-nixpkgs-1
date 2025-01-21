From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyquaternion: Patch for numpy2 support
Date: Tue, 21 Jan 2025 14:09:45 +0000
Message-ID: <375540.rc1923796199@nixpkgs.nixlore.dev>
In-Reply-To: <375540.patch.c1094176e863@nixpkgs.nixlore.dev>
References: <375540@nixpkgs.nixlore.dev> <375540.patch.c1094176e863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375540#discussion_r1923796199
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquaternion/numpy2-repr.patch b/pkgs/development/python-modules/pyquaternion/numpy2-repr.patch
> @@ -0,0 +1,26 @@
> [...]
> +@@ -141,11 +141,20 @@ class Quaternion:
> +         Raises:
> +             ValueError: Invalid length or non-numeric value
> +         """
> ++        def eval_repr(e):
> ++            if isinstance(e, str):
> ++                try:
> ++                    return eval(e)

This looks unsafe

Are you trying to parse a string representation for a float?

If yes you can parse it as JSON
