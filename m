From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: impersonation with curl-cffi not working (again?)
Date: Fri, 04 Jul 2025 15:42:04 +0000
Message-ID: <402179.c3036732329@nixpkgs.nixlore.dev>
In-Reply-To: <402179@nixpkgs.nixlore.dev>
References: <402179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402179#issuecomment-3036732329
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgarvin: The standalone Linux binaries are not expected to work on NixOS. I'm getting the following error: `SSL: CERTIFICATE_VERIFY_FAILED`.

For a quick workaround, replace `yt-dlp` in your `configuration.nix` by:

```
(callPackage (import (builtins.fetchurl {
  url = "https://raw.githubusercontent.com/NixOS/nixpkgs/da2504032ba518133db8f559862d95bc95b1f81c/pkgs/by-name/yt/yt-dlp/package.nix";
  sha256 = "sha256:1ffrks7nk9s30g70k6b5qfyiy9ad8ydsqkq3y69f35pfxqblwfb7";
})) {})
```

This uses the binary builds for curl-cffi (#413385).
