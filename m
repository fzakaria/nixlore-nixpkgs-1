From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Tue, 03 Sep 2024 10:37:07 +0000
Message-ID: <338795.rc1741832313@nixpkgs.nixlore.dev>
In-Reply-To: <338795.rc1741372290@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.rc1741372290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1741832313
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch b/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch
> @@ -0,0 +1,60 @@
> [...]
> ++++ b/src/process_pipeline.c
> +@@ -171,7 +171,15 @@ mp_process_find_all_processors(GtkListStore *store)
> +                         store, &iter, 0, buffer, 1, "(system) postprocess.sh", -1);
> +         }
> + 
> +-        // Check packaged /usr/share/megapixels/postprocess.sh
> ++        // Check system /run/current-system/sw/share/megapixels/postprocess.sh
> ++        sprintf(buffer, "/run/current-system/sw/share/megapixels/postprocess.sh");

Yeah, that's the downside. The upside is that if the user selects this postprocessor in the settings, the setting will keep working even if the Nix store hash of the script changes. I'm in favor of keeping it this way. What do you think?
