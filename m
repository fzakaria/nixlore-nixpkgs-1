From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton: fix torch.compile
Date: Fri, 03 Jan 2025 22:02:44 +0000
Message-ID: <369495.rc1902200136@nixpkgs.nixlore.dev>
In-Reply-To: <369495.rc1900438281@nixpkgs.nixlore.dev>
References: <369495@nixpkgs.nixlore.dev> <369495.rc1900438281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369495#discussion_r1902200136
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -69,20 +69,40 @@ buildPythonPackage {
> [...]
> +    ''
> +    # Patch the triton source to not use ldconfig.
> +    # https://github.com/triton-lang/triton/blob/2939d86fc5c4bbb64fd04fd5346a6dbed3bc3c85/third_party/nvidia/backend/driver.py#L27
> +    + ''
> +      substituteInPlace "$NIX_BUILD_TOP/$sourceRoot/third_party/nvidia/backend/driver.py" \
> +        --replace-fail \
> +          'libs = subprocess.check_output(["/sbin/ldconfig", "-p"]).decode()' \
> +          'libs = ""'

Wait. This thread was about the patch, not about the stubs part. And the patch is not in the diff, did it get lost in the push?
