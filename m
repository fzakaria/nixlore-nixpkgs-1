From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Thu, 11 Apr 2024 10:10:02 +0000
Message-ID: <303084.c2049361108@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-2049361108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The app is `DBusActivatable` so the `Exec` should not be used at all according to spec https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-1.1.html#recognized-keys

> if it's ok to add `glib` to `propagatedBuildInputs`

That would not do anything to fix. Propagation only makes the input available in build environment of the packages that depend on the propagator. It is up to the build script to do anything with it, which most won't.

It would be possible to patch the desktop file to use absolute path to `gapplication` but that has its own issues. And again, the `Exec` should not be used.
