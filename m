From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 16:01:39 +0000
Message-ID: <419593.rc2243172668@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2241033141@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2241033141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2243172668
X-GitHub-Login: Twey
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

I agree with the rationale, it's just unfortunate that `callPackage`'s convention doesn't leave anywhere to safely put arguments that aren't supposed to be provided by `callPackage`.

It would be nice if we could do

```nix
plover.override {
  python3Packages.xlib = …;
}
```

but alas :)
