From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 28 Jan 2025 00:36:46 +0000
Message-ID: <370444.rc1931365805@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1931365805
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +      # check if all files are present or all files are missing
> +      # if not, they are in an incosistent state and we bail out
> +      ${lib.concatMapStringsSep "\n" (gen: ''
> +        all_files_missing=true
> +        all_files_present=true
> +        ${lib.concatMapStringsSep "\n" (file: ''
> +          if test -e ${file.path} ; then

Does this need shell escaping? (could `file.path` have spaces in it?)
