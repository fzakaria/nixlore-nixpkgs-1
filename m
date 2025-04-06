From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 20:49:16 +0000
Message-ID: <396271.rc2030267224@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2030240166@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2030240166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030267224
X-GitHub-Login: scriptod911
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

You're right, it might not be strictly needed for the build itself, as the plugin is obscure and we aren't providing its dependency (`libmimerapi.so`). The intention was just to proactively remove the dependency link from the plugin's ELF header to prevent any potential (though unlikely) runtime issues if the plugin were ever loaded. It seems harmless to keep as a cleanup step, but I can remove the command if you feel strongly against it.
