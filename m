From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Fri, 19 Jan 2024 23:49:09 +0000
Message-ID: <282148.rc1460017907@nixpkgs.nixlore.dev>
In-Reply-To: <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev> <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#discussion_r1460017907
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -1,89 +1,62 @@
> [...]
> -      unix/emacs/emacs.gyp:mozc_emacs_helper \
> -      server/server.gyp:mozc_server \
> -      gui/gui.gyp:mozc_tool \
> -      renderer/renderer.gyp:mozc_renderer
> -
> -    runHook postBuild
> +  postPatch = ''
> +    substituteInPlace src/config.bzl \

```suggestion
    substituteInPlace config.bzl \
```
