From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Sat, 13 Jul 2024 12:31:29 +0000
Message-ID: <324248.rc1676819189@nixpkgs.nixlore.dev>
In-Reply-To: <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev> <324248.patch.15d5ce368772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#discussion_r1676819189
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix b/pkgs/development/mobile/xcodeenv/compose-xcodewrapper.nix
> @@ -22,23 +42,10 @@ stdenv.mkDerivation {
> [...]
> -    currVer=$($out/bin/xcodebuild -version | head -n1)
> -    ${if allowHigher then ''
> -    if [ -z "$(printf '%s\n' "${version}" "$currVer" | sort -V | head -n1)""" != "${version}" ]
> -    '' else ''
> -    if [ -z "$(echo $currVer | grep -x 'Xcode ${version}')" ]
> -    ''}
> -    then
> -        echo "We require xcodebuild version${if allowHigher then " or higher" else ""}: ${version}"

@toonn : look at what already exists in nixpkgs. this wrapper script served the business of moderating an xcode version. my changes just improve this a bit further.
