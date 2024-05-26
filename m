From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman is broken on unstable
Date: Sun, 26 May 2024 10:06:09 +0000
Message-ID: <314108.c2132161794@nixpkgs.nixlore.dev>
In-Reply-To: <314108@nixpkgs.nixlore.dev>
References: <314108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314108#issuecomment-2132161794
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the culprit. I recently tried Deepin which uses dde-daemon. dde-daemon creates `/usr/share/uadp`. Removing `/usr/share` altogether makes podman work again.

A fix was introduced in https://github.com/NixOS/nixpkgs/pull/229924 but got reverted in https://github.com/NixOS/nixpkgs/commit/8e91f7c70d8ac339fda384f0bf029b02ca171700 for some reason. @wineee ?
