From: "TomHutter" <TomHutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: customization function makeScopeWithSplicing' messes up bash-completion for nix-shell -p
Date: Mon, 29 Jan 2024 11:00:06 +0000
Message-ID: <284162.c1914452586@nixpkgs.nixlore.dev>
In-Reply-To: <284162@nixpkgs.nixlore.dev>
References: <284162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284162#issuecomment-1914452586
X-GitHub-Login: TomHutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build an overlay to delete all strings in `${packages[*]}` ending with '  via `sed` before feeding them to `compgen`.

/etc/nixos/configuration.nix:
~~~nix
  nixpkgs.overlays = [
    (final: prev:
      {
        nix-bash-completions = prev.nix-bash-completions.overrideAttrs (old: {
          patches = (old.patches or []) ++ [
            /etc/nixos/overlays-compat/_nix.patch
          ];
        });
      }
    )
  ];
~~~

with patchfile /etc/nixos/overlays-compat/_nix.patch:

~~~patch
diff --git a/_nix b/_nix
index 455c173..8d688ad 100644
--- a/_nix
+++ b/_nix
@@ -58,6 +58,9 @@ function _nix_attr_paths () {
 NIX_FILE
     ))

+    # Drop functions like makeScopeWithSplicing' (single quote at the end)
+    local -a packages=($(echo ${packages[*]} | sed "s/ [^ ]*'//g"))
+
     # Don't insert space as we'll too often have to backspace and add a '.'
     compopt -o nospace
     # Generate the completion list prefixed with $attr_path and match against
~~~

Now bash-completion for `nix-shell -p` works again for letters a-z.
