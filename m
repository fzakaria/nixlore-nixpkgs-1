From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 13:21:30 +0000
Message-ID: <419593.rc2242679132@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2241033141@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2241033141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2242679132
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plover/package.nix b/pkgs/by-name/pl/plover/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  rtf-tokenize ? python3Packages.rtf-tokenize,
> +  setuptools ? python3Packages.setuptools,
> +  versionCheckHook,
> +  wcwidth ? python3Packages.wcwidth,
> +  wheel ? python3Packages.wheel,
> +  xlib ? python3Packages.xlib,
> +
> +  python3Packages,

I mean, this is a pattern I'd like to see more of (it makes `.override`-ing specific dependencies significantly easier, as could be seen by the overriding of qt dependencies in `plover-dev`), but since you guys are strongly against it I'll remove it. The risk of a package in the top-level set being introduced with the same name _is_ something I considered, but I deemed it not a huge problem because it can be pretty easily fixed downstream if such a problem does crop up, due to that `.override` behavior previously mentioned.

Also, it makes this look a lot worse:

```nix
plover.override {
  inherit wrapQtAppsHook;
}
```

to

```nix
plover.override {
  libsForQt5 = qt6;
}
```
