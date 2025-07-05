From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: improvements to derivation (no rebuild)
Date: Sat, 05 Jul 2025 16:08:27 +0000
Message-ID: <417564.rc2187410977@nixpkgs.nixlore.dev>
In-Reply-To: <417564.patch.0caffc0c071d@nixpkgs.nixlore.dev>
References: <417564@nixpkgs.nixlore.dev> <417564.patch.0caffc0c071d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417564#discussion_r2187410977
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/update-patch-set.sh b/pkgs/shells/bash/update-patch-set.sh
> @@ -22,8 +22,10 @@ set -e
> [...]
>  rm -vf "$PATCH_LIST"
>  
> -wget "https://tiswww.case.edu/php/chet/gpgkey.asc"
> -echo "4ef5051ce7200241e65d29c11eb57df8  gpgkey.asc" > gpgkey.asc.md5
> +# https://savannah.gnu.org/projects/bash/: Group Admins: Chet Ramey
> +# https://savannah.gnu.org/users/chet: Download GPG Key
> +wget "https://savannah.gnu.org/people/viewgpg.php?user_id=2590" -O gpgkey.asc
> +echo "d94dc6b8baa5b673971350236e95957f  gpgkey.asc" > gpgkey.asc.md5

We should probably drop MD5 verification rather than updating it…
