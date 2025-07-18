From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 18 Jul 2025 23:36:04 +0000
Message-ID: <395534.rc2217038876@nixpkgs.nixlore.dev>
In-Reply-To: <395534.rc2217038433@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.rc2217038433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2217038876
X-GitHub-Login: kenshineto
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

This had to be done since the code is written with electron 9 in mind, without this it fails to load. :/
