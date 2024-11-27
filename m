From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Wed, 27 Nov 2024 14:42:59 +0000
Message-ID: <343806.c2504054802@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2504054802
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this workaround:


```
    (
      let
        wrapped = pkgs.writeShellScriptBin "prusa-slicer" ''
          export LIBGL_ALWAYS_SOFTWARE=1
          exec ${pkgs.prusa-slicer}/bin/prusa-slicer "$@"
        '';
      in
      pkgs.symlinkJoin {
        name = "prusa-slicer";
        paths = [
          wrapped
          pkgs.prusa-slicer
        ];
      }
    )
```
