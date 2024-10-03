From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:36:43 +0000
Message-ID: <346043.rc1786072434@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.121149836ef2@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.121149836ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786072434
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode-project-check-hook/setup-hook.sh b/pkgs/os-specific/darwin/xcode-project-check-hook/setup-hook.sh
> @@ -0,0 +1,20 @@
> +# Verify that the Xcode project has not changed unexpectedly. This is only useful for source releases that are
> +# being built with other build systems (e.g., Meson) instead of xcbuild.
> +
> +verifyXcodeProjectHash() {
> +  hashType=$(echo $xcodeHash | cut -d- -f1)
> +  expectedHash=$(echo $xcodeHash | cut -d- -f2)

Any chance of `$xcodeHash` being unset when this is?

I would like to see `<<<` here rather than the unquoted `echo $xcodeHash |`, and maybe even an `IFS=- readarray …` instead of the `cut` calls. (This is defensive programming territory, of course, but the later references are all quoted.)
