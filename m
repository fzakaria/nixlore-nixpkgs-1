From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:32:38 +0000
Message-ID: <346043.rc1786812830@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786075591@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786075591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786812830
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

I can’t comment on what made SDK updates difficult in the past, but my impression is that finding the right headers was pretty difficult due to headers being missing, old, wrong, or incomplete. Trying to work around that is a massive time suck (which I started going down early in this work).

The 10.12 SDK also tries to build some frameworks. From what I can tell (having looked at building configd), the source to frameworks has gotten more and more incomplete over the releases. Trying to find or recreate that missing source is probably contributed to the difficulty of updating the SDK in the past.
