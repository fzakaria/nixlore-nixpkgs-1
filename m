From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.10.2 -> 0.10.5
Date: Sun, 21 Apr 2024 21:52:43 +0000
Message-ID: <305845.rc1573929300@nixpkgs.nixlore.dev>
In-Reply-To: <305845.patch.4908b1a60422@nixpkgs.nixlore.dev>
References: <305845@nixpkgs.nixlore.dev> <305845.patch.4908b1a60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305845#discussion_r1573929300
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
> @@ -102,19 +102,19 @@ trivial, so I'll also link to some real-world examples:
> [...]
> -      file .
> -    '';
> +    inputs = [ file ];
> +    interpreter = "${bash}/bin/bash";
> +  } ''
> +    echo "Hello"
> +    file .
> +  '';

Someone updated this file in a recent treewide commit that focused on ensuring all Nix code in markdown blocks is valid.

Since I generate this doc from resholve and copy it in when it differs, I needed to update the code I generate these from. In the process I corrected an errant fix and picked some formatting nits.
