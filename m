From: "ComputeDragon" <ComputeDragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: s3backer: build with nbd support
Date: Fri, 18 Apr 2025 13:00:37 +0000
Message-ID: <397936.c2815406552@nixpkgs.nixlore.dev>
In-Reply-To: <397936@nixpkgs.nixlore.dev>
References: <397936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397936#issuecomment-2815406552
X-GitHub-Login: ComputeDragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
	inputs
}:
{
  modifications = final:prev: {
    # Compile s3backer with nbd support
    s3backer-nbd = prev.s3backer.overrideAttrs (oldAttrs: {
      nativeBuildInputs =
        oldAttrs.nativeBuildInputs
        ++ (with prev; [
          nbdkit
          nbd
        ]);
      preConfigure = ''
        # Set this to prevent copying the dynamic libraries over to nbdkit
        export NBDKIT_PLUGINDIR="$out/lib"
      '';
    });

    nbdkit-wrapped = prev.nbdkit.overrideAttrs (oldAttrs: {
      nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [
        # Use libtoool to copy dynamic libs
        prev.libtool
      ];
      buildInputs = (oldAttrs.buildInputs or [ ]) ++ [
        final.s3backer-nbd
      ];
      postInstall = ''
        libtool --mode=install cp ${final.s3backer-nbd}/lib/nbdkit-s3backer-plugin.so $out/lib/nbdkit/plugins
        cp ${final.s3backer-nbd}/lib/nbdkit-s3backer-plugin.la $out/lib/nbdkit/plugins
      '';
    });

    s3backer-wrapped = prev.s3backer.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [
        # Rewrap s3backer with the updated nbdkit
        final.nbdkit-wrapped
        prev.nbd
      ];
      preConfigure = ''
        export NBDKIT_PLUGINDIR="$out/lib"
      '';
    });
  }		
}
```

Got it done, as an overlay for now. The first part `s3backer-nbd` is easy to merge. But I'm not so sure about the next two. Is this the best way to deal with cyclic dependencies?

cc nbdkit maintainer @lukts30
