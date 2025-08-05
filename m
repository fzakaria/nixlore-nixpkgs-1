From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Potentially deprecate or change source for Duckstation due to License Change
Date: Tue, 05 Aug 2025 11:28:24 +0000
Message-ID: <341915.c3154818504@nixpkgs.nixlore.dev>
In-Reply-To: <341915@nixpkgs.nixlore.dev>
References: <341915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341915#issuecomment-3154818504
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AUR did all the mentioned strategies: `duckstation` package, frozen in time in the GPL commit, with patches to keep it building, appropriated for packaging and distributing if needed; `duckstation-git` building from the latest commit, violating license but only (supposedly) on users' computers; and `duckstation-qt-bin` extracting and repacking the official AppImage.

But said author was angry even with this scenario. According to reports I read on what he wrote on Discord, what he wants for AUR is:

> 1. Rename the current ("duckstation") GPL commit package to "duckstation-gpl",
> 2. Provide an appimage PKGBUILD, which auto updates itself (not possible, said maintainers still need to push it),
> 3. Wipe the -git PKGBUILD

His idea of AppImage in a PKGBUILD is distributing it untouched, not even repackaging. He also doesn't want people using the Flatpak one.

---

So, everything proposed here would also only infuriate him. The only idea that comes to mind is replacing it with a `duckstation-launcher`, just the bash script calling the appimage-run with the right missing dependencies, keeping in mind that we would need to allow the appimage to auto-update.

Sincerely, we're better off without it.
