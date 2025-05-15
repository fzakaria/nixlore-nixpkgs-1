From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop: Cannot handle `io.element.desktop:` URL
Date: Thu, 15 May 2025 07:39:52 +0000
Message-ID: <407150.c2882867634@nixpkgs.nixlore.dev>
In-Reply-To: <407150@nixpkgs.nixlore.dev>
References: <407150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407150#issuecomment-2882867634
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop file only supports the `element:` scheme at the moment.
Seems like https://github.com/element-hq/element-desktop/commit/6c98dbed0ed38d1978516f5aa3149fd2e611d382 added the `io.element.desktop` scheme, but the desktop file in nixpkgs was not updated to reflect this.
Should be as simple as adding `x-scheme-handler/io.element.desktop` to the `mimeTypes = [...]` list in the package definition.


Opened https://github.com/NixOS/nixpkgs/pull/407281
