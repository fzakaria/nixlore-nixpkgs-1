From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyquaternion: Patch for numpy2 support
Date: Tue, 21 Jan 2025 15:10:42 +0000
Message-ID: <375540.rc1923901702@nixpkgs.nixlore.dev>
In-Reply-To: <375540.rc1923796199@nixpkgs.nixlore.dev>
References: <375540@nixpkgs.nixlore.dev> <375540.rc1923796199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375540#discussion_r1923901702
X-GitHub-Login: rowanG077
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

Ah yes of course.

The unit test assume that (among others) that `repr(np.float64(0.1234))` is a parseable float. That used to be the case in numpy 1 as `repr(np.float64(0.123))` is `"0.123"`. But in numpy 2 it becomes  "np.float64(0.123)"` which means simple casting it to `float` fails.  So json won't work either.

I have fixed the test only now. There really is not a good way to support exactly as it was before. `bbox` is failing because it requires numpy < 2.0.0 which is unrelated to this PR.
