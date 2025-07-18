From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: modernize Python package pytest flags and move away from `pytestFlagsArray`
Date: Fri, 18 Jul 2025 16:30:43 +0000
Message-ID: <424782.c3090014072@nixpkgs.nixlore.dev>
In-Reply-To: <424782@nixpkgs.nixlore.dev>
References: <424782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424782#issuecomment-3090014072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be in a `if use_internet` block:

```
        if use_internet:
            with working_directory(checkout_dir):
                result = os.system("git pull")

            if result != 0:
                request.config.cache.set("imageio_test_binaries", None)
>               raise RuntimeError(
                    "Cache directory is corrupt. Delete `.test_images` at project root."
                )
E               RuntimeError: Cache directory is corrupt. Delete `.test_images` at project root.
```
