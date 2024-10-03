From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:26:14 +0000
Message-ID: <346043.rc1786806249@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786075591@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786075591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786806249
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xcode-project-check-hook/setup-hook.sh b/pkgs/os-specific/darwin/xcode-project-check-hook/setup-hook.sh
> @@ -0,0 +1,20 @@
> [...]
> +  hash=$(openssl "$hashType" -binary "$sourceRoot/$xcodeProject/project.pbxproj" | base64)
> +
> +  if [ "$hash" != "$expectedHash" ]; then
> +    echo "error: hash mismatch in $xcodeProject/project.pbxproj"
> +    echo "        specified: $xcodeHash"
> +    echo "           got:    $hashType-$hash"
> +    echo
> +    echo 'Upstream Xcode project has changed. Update `meson.build` with any changes, then update `xcodeHash`.'

Hashing the project file and checking it was requested in the review of https://github.com/NixOS/nixpkgs/pull/307880. This hook is extracting that check to make it available to other source release packages.

The source releases that are built with Meson are all fairly trivial, so I’m not concerned about that happening. Most of the checks are for new files or changes to any preprocessor macros or flags used to build them.
