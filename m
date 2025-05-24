From: "Fractal-Tess" <Fractal-Tess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulauncher: Namespace WebKit2 not available for version 4.0
Date: Sat, 24 May 2025 07:39:04 +0000
Message-ID: <409289.c2906565852@nixpkgs.nixlore.dev>
In-Reply-To: <409289@nixpkgs.nixlore.dev>
References: <409289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409289#issuecomment-2906565852
X-GitHub-Login: Fractal-Tess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Oneechan69

There are two options. One is to update your flake lockfile to the newest version of nixpkgs via the command `nix flake update` and then rebuild as usual. This should pull in the new changes from the pr that resolves this issue.

The other option is to make an overlay, fixing the the pkg yourself via an overlay (which is what I did)

Here is my `overlay-ulauncher.nix`

```nix
self: super: {
  ulauncher_patched = super.ulauncher.overrideAttrs (old: {
    buildInputs = (old.buildInputs or [ ]) ++ [ super.webkitgtk_4_0 ];
    postInstall = (old.postInstall or "") + ''
      wrapProgram $out/bin/ulauncher \
        --set GI_TYPELIB_PATH "${super.webkitgtk_4_0}/lib/girepository-1.0"
    '';
  });
}
```

The you can look up how to include this overlay in your flake, and instead of installing ulauncher, you install ulauncher_patched.
