From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: basedpyright
Date: Sat, 08 Feb 2025 09:51:34 +0000
Message-ID: <380079.c2644791642@nixpkgs.nixlore.dev>
In-Reply-To: <380079@nixpkgs.nixlore.dev>
References: <380079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380079#issuecomment-2644791642
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an overlay that will resolve the issue

```nix
final: prev: {
  basedpyright = prev.basedpyright.overrideAttrs (old: {
    postInstall =
      old.postInstall
      + ''
        # Remove dangling symlinks created during installation (remove -delete to just see the files, or -print '%l\n' to see the target
        find -L $out -type l -print -delete
      '';
  });
}
```
