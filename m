From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: mkDerivation rec {} -> mkDerivation (finalAttrs: {})
Date: Sun, 18 May 2025 01:30:11 +0000
Message-ID: <404265.c2888695803@nixpkgs.nixlore.dev>
In-Reply-To: <404265@nixpkgs.nixlore.dev>
References: <404265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404265#issuecomment-2888695803
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue with overriding where `finalAttrs` in `src` is the same as `rec` isn't resolved yet (see #310373), so I don't really see a point to this.

If `src` refers to `finalAttrs.version`, it removes the need to change any other attributes than `outputHash` in `src`:

https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1979152319
