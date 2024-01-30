From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monitorcontrol: 4.1.0 -> 4.2.0
Date: Tue, 30 Jan 2024 14:20:54 +0000
Message-ID: <284221.rc1471311206@nixpkgs.nixlore.dev>
In-Reply-To: <284221.rc1470214317@nixpkgs.nixlore.dev>
References: <284221@nixpkgs.nixlore.dev> <284221.rc1470214317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284221#discussion_r1471311206
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/monitorcontrol/default.nix b/pkgs/applications/misc/monitorcontrol/default.nix
> @@ -1,19 +1,40 @@
> [...]
> +  unpackCmd = ''
> +    echo "File to unpack: $curSrc"
> +    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
> +    mnt=$(mktemp -d -t ci-XXXXXXXXXX)
> +
> +    function finish {
> +      echo "Detaching $mnt"
> +      /usr/bin/hdiutil detach $mnt -force

7zz works.
