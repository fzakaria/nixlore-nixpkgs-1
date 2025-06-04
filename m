From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 04 Jun 2025 16:47:38 +0000
Message-ID: <361571.rc2127035308@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.37d228752438@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.37d228752438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2127035308
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    # Remove hard-coded absolute path to the pihole script, rely on it being provided by $PATH
> +    # Use execvp instead of execv so PATH is followed
> +    substituteInPlace src/api/action.c \
> +      --replace-fail "/usr/local/bin/pihole" "pihole" \
> +      --replace-fail "execv" "execvp"
> +
> +    substituteInPlace src/database/network-table.c \
> +      --replace-fail "ip neigh show" "${iproute2}/bin/ip neigh show" \

```suggestion
      --replace-fail "ip neigh show" "${lib.getExe' iproute2 "ip"} neigh show" \
