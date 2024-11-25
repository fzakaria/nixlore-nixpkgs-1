From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out of memory error from Cairo when creating PDF from Xournal++
Date: Mon, 25 Nov 2024 14:24:11 +0000
Message-ID: <358284.c2498158691@nixpkgs.nixlore.dev>
In-Reply-To: <358284@nixpkgs.nixlore.dev>
References: <358284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358284#issuecomment-2498158691
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be caused by a regression introduced in September in `18.2.` and was alledgedly fixed [by this commit](https://gitlab.freedesktop.org/cairo/cairo/-/commit/b9eed915f9a67380e7ef9d8746656455c43f67e2).

I worked around this with an overlay (no time to do more this week):

```
final: prev: {
  cairo = prev.cairo.overrideAttrs (fattr: pattr: {
    src = prev.fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "cairo";
      repo = "cairo";
      rev = "33173d9f1a79a58d518ffbe0e597bd4ca9bf1464";
      sha256 = "sha256-9Upzj0SlEwwjQ6dtqrYAxDtBo3um3MXyRi8xQH0UFwk=";
    };
    buildInputs = pattr.buildInputs ++ [prev.lzo];
  });
}
```

This is still extremely painful due to `cairo` being very deep in your typical dep graph (so _huge_ rebuild)

:warn: Not confirmed yet, still building (hope I don't get an OOM on libreoffice or qtwebengine or some such)

If you have work to do, better get a `nixos-unstable` from about a week back I guess.
