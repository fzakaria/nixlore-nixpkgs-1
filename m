From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 18 Jul 2025 23:35:00 +0000
Message-ID: <395534.rc2217038433@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2217038433
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/0001-fix-source.patch b/pkgs/by-name/un/unofficial-homestuck-collection/0001-fix-source.patch
> @@ -0,0 +1,40 @@
> [...]
> ++++ b/src/background.js
> +@@ -747,7 +747,8 @@ async function createWindow () {
> +     titleBarStyle: 'hidden',
> +     autoHideMenuBar: true,
> +     webPreferences: {
> +-      nodeIntegration: process.env.ELECTRON_NODE_INTEGRATION,
> ++      nodeIntegration: true,
> ++      contextIsolation: false,

FWIW this is also a pretty bad security hole, I think. I don’t know if the collection loads any web content anywhere other than the Bandcamp pages, but Electron is really not great security‐wise as a browser engine for untrusted web content, and disabling their baseline security features like this makes it a lot worse.
