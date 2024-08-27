From: "MichaelBrunn3r" <MichaelBrunn3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plots: GLSL 3.30 is not supported
Date: Tue, 27 Aug 2024 10:01:25 +0000
Message-ID: <336981.c2312091183@nixpkgs.nixlore.dev>
In-Reply-To: <336981@nixpkgs.nixlore.dev>
References: <336981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336981#issuecomment-2312091183
X-GitHub-Login: MichaelBrunn3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I got an overlay working that just wraps the program and sets `GDK_DEBUG=gl-prefer-gl`

```nix
{
  pkgs,
  ...
}: {
  config = {
    environment.systemPackages = with pkgs; [
      plots
    ];

    nixpkgs = {
      overlays = [
        (self: super: {
          plots = super.plots.overrideAttrs (old: {
            buildInputs = old.buildInputs ++ [pkgs.makeWrapper];
            postInstall =
              old.postInstall
              or ""
              + ''
                wrapProgram "$out/bin/plots" --set GDK_DEBUG gl-prefer-gl
              '';
          });
        })
      ];
    };
  };
}
```

Now running `plots` from the CLI or Gnome Shortcut works without issue 👍️
