From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:39:16 +0000
Message-ID: <346043.rc1786075591@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.121149836ef2@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.121149836ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786075591
X-GitHub-Login: emilazy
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

Meta‐commentary: I worry there is going to be a day where “updating the Meson build systems for upstream Apple source release changes to unreadable Xcode project files” becomes a burden like the ones that got in the way of bumping the SDK in the past. But I trust your judgement that making `xcbuild` work here is not worth the pain.
