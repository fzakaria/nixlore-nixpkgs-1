From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno-cli: init at 1.34.2
Date: Thu, 07 Nov 2024 15:42:55 +0000
Message-ID: <354111.c2462564881@nixpkgs.nixlore.dev>
In-Reply-To: <354111@nixpkgs.nixlore.dev>
References: <354111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354111#issuecomment-2462564881
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucasew I published the PR before it was working to avoid duplicated work, but thanks for the testing nonetheless!

The `MODULE_NOT_FOUND` error is fixed now, but the packaging needs improvement. Even tho this is a CLI app, removing ~~`cairo`~~, `pango`, `ELECTRON_SKIP_BINARY_DOWNLOAD = 1;` makes the build fail as `buildNpmPackage` downloads every dependency of all workspaces. ~~I was thinking of using `npmWorkspace = "packages/bruno-cli"`, but that doesn't seem to work, probably because it depends on other workspaces.~~  `npmWorkspace = "packages/bruno-cli"`seems to help but it's still trying to use unnecessary packages like electron.

Another issue is `bruno-cli` package doesn't have a build command, so I resorted to copying the entirety of `node_modules` (and other packages temporarily) that takes a whopping 1.9G of disk space.
