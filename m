From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Thu, 29 May 2025 03:16:28 +0000
Message-ID: <404045.rc2113095161@nixpkgs.nixlore.dev>
In-Reply-To: <404045.rc2105776377@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.rc2105776377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2113095161
X-GitHub-Login: JuneStepp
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

That would probably only make sense with the original non-readonly add-ons folder.

For just trying stuff out, you could use the unwrapped Anki executable or run it with a custom `ANKI_ADDONS` if the wrapper is changed to use `--set-default`.
