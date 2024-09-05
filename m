From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: move to by-name
Date: Thu, 05 Sep 2024 21:30:23 +0000
Message-ID: <339851.rc1746178673@nixpkgs.nixlore.dev>
In-Reply-To: <339851.patch.8ce0231474a8@nixpkgs.nixlore.dev>
References: <339851@nixpkgs.nixlore.dev> <339851.patch.8ce0231474a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339851#discussion_r1746178673
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/update.sh b/pkgs/by-name/zo/zoom-us/update.sh
> @@ -4,7 +4,7 @@
>  set -eu -o pipefail
>  
>  scriptDir=$(cd "${BASH_SOURCE[0]%/*}" && pwd)
> -nixpkgs=$(realpath "$scriptDir"/../../../../..)
> +nixpkgs=$(realpath "$scriptDir"/../../../..)

Well, the CI can't see this (since it is not a Nix file), but it violates the "hermetic principle" from RFC 140, in which paths outside the directory should not be accessible.
