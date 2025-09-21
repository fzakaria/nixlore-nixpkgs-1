From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Sun, 21 Sep 2025 12:13:48 +0000
Message-ID: <397937.rc2366203560@nixpkgs.nixlore.dev>
In-Reply-To: <397937.rc2366188943@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev> <397937.rc2366188943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#discussion_r2366203560
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-hop/package.nix b/pkgs/by-name/ap/apache-hop/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  glibLibDir = lib.getLib glib + "/lib";
> +  hopDir = "$out/share/apache-hop";
> +
> +  # For being able to set $HOP_AUDIT_FOLDER and $HOP_CONFIG_FOLDER
> +  # to user-dependant values (e.g. to paths in their $HOME)
> +  # we have to do variable expansion at wrapper script runtime.
> +  # That's why we set them in `--run` rather than with `--set`.
> +  wrapHopTool = toolName: ''

This only requires adding two lines to the script, one to set HOP_JAVA_HOME and another to start the application. Using makeWrapper means nesting an extra layer of scripts and has no foreseeable benefit.
