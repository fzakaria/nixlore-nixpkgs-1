From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Thu, 08 May 2025 12:36:11 +0000
Message-ID: <293498.rc2079632114@nixpkgs.nixlore.dev>
In-Reply-To: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r2079632114
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh b/pkgs/os-specific/darwin/install-binary-package/unpack-dmg-pkg.sh
> @@ -0,0 +1,29 @@
> [...]
> +    popd
> +}
> +
> +_unpack() {
> +    # Exclude */Applications files from extraction as they may
> +    # contain a dangerous link path, causing 7zz to error.
> +    # Exclude *com.apple.provenance xattr files from extraction as they
> +    # break the an application's signature and notarization.

"break the an application's" -> "break the application's"


```suggestion
    # breaks the application's signature and notarization.
```
