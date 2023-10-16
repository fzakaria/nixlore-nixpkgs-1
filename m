From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: provide a way to set `PAPERLESS_SECRET_KEY` safely
Date: Mon, 16 Oct 2023 11:18:24 +0000
Message-ID: <261085.c1764252912@nixpkgs.nixlore.dev>
In-Reply-To: <261085@nixpkgs.nixlore.dev>
References: <261085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261085#issuecomment-1764252912
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could fail in prestart, if there is no secret key in the environment.

```patch
diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 9b8bd62809c5..fb5a427bbc79 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -252,6 +252,11 @@ in
 
           echo ${pkg.version} > "$versionFile"
         fi
+
+        if [ -z "$PAPERLESS_SECRET_KEY" ]; then
+          echo "Refusing to start without PAPERLESS_SECRET_KEY. See https://docs.paperless-ngx.com/configuration/#PAPERLESS_SECRET_KEY."
+          exit 1
+        fi
       ''
       + optionalString (cfg.passwordFile != null) ''
         export PAPERLESS_ADMIN_USER="''${PAPERLESS_ADMIN_USER:-admin}"
