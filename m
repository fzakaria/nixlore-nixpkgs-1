From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 24 May 2025 10:00:11 +0000
Message-ID: <404045.rc2105776377@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2105776377
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/patches/allow-setting-addons-folder.patch b/pkgs/games/anki/patches/allow-setting-addons-folder.patch
> @@ -0,0 +1,15 @@
> [...]
> +--- a/qt/aqt/profiles.py
> ++++ b/qt/aqt/profiles.py
> +@@ -310,7 +310,9 @@ def profileFolder(self, create: bool = True) -> str:
> +         return path
> + 
> +     def addonFolder(self) -> str:
> +-        return self._ensureExists(os.path.join(self.base, "addons21"))
> ++        path = Path(os.environ.get("ANKI_ADDONS") or Path(self.base) / "addons21")

Do you know how difficult it would be to load both NixOS and Anki-installed addons? Sometimes I just want to try some addons before I decide if I want to use them or not and it would be useful to just install/delete them with Anki before going through the effort of packaging.

**PS:** Conflict-wise, the former can be given a higher priority at load-time.
