From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 12 Jan 2024 16:19:32 +0000
Message-ID: <276866.rc1450665736@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1450640775@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1450640775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1450665736
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,294 @@
> [...]
> +                    ${bupstash} new-sub-key \
> +                      -k ${keysDir}/master.key \
> +                      -o ${keysDir}/list.key \
> +                      --list-contents
> +
> +                  elif [ -f '${keysDir}/master.key' ]; then
> +                    echo "[!] The master key for the job '${name}' is present, you might want to store it offline and delete it on the server."
> +                  fi

It is very reasonable, I removed this mechanism, and added a `key` option to the jobs
