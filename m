From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-icon-theme: 46.0 -> 46.2
Date: Tue, 25 Jun 2024 05:18:23 +0000
Message-ID: <316416.c2187998795@nixpkgs.nixlore.dev>
In-Reply-To: <316416@nixpkgs.nixlore.dev>
References: <316416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316416#issuecomment-2187998795
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is not clear to me what marking the theme as `Hidden` will actually do in different libraries and apps. 

Even though it is marked as Hidden, GNOME apps continue to use it. Apps like KDE's Kate, which rely on a theme adhering to the theme, have missing icons due to no other icon themes available to fallback to.

> According to the [spec](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html#idm46301978638288), it is supposed to hide it from selection but what should a settings app display in the case such theme is selected/enabled by default. Looks like GNOME Tweaks, at least, only checks for presence of `index.theme` file so `Hidden` key is ignored.

GNOME ignores the spec, and does not implement it.

This is already an issue in GNOME 46 according to https://github.com/NixOS/nixpkgs/issues/315451#issuecomment-2184713292, so let's not delay it any further and merge this.

I still think on the distro side we should ship `adwaita-icon-theme-legacy` by default so that issues like these never occur.
