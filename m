From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 21:25:22 +0000
Message-ID: <396271.rc2030275661@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030240166@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030240166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030275661
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    # patch MimerSQL plugin dependency (obscure, safe to remove dep)
> +    local sql_plugin_dir="$out/opt/freedownloadmanager/plugins/sqldrivers"
> +    if [ -f "$sql_plugin_dir/libqsqlmimer.so" ]; then
> +      patchelf --remove-needed libmimerapi.so "$sql_plugin_dir/libqsqlmimer.so" || echo "Warning: Failed to patch libqsqlmimer.so"
> +    fi
> +
> +    # verify MySQL plugin exists, autoPatchelfHook handles its deps now.

I meant line 99 and onwards. Throwing a warning when that mysql plugin isn't present. Does that matter?
