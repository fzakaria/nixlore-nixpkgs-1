From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.3.5 -> 0.3.6
Date: Fri, 10 Jan 2025 23:16:09 +0000
Message-ID: <372738.c2584758503@nixpkgs.nixlore.dev>
In-Reply-To: <372738@nixpkgs.nixlore.dev>
References: <372738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372738#issuecomment-2584758503
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly not entirely sure about my proposed solution, but first the issues: 
7zz does not work well with signed (notarized) App Bundles. It seems to mess up the Structure entirely and does not add the required xattr. 
See the brief diff, I created from comparing dmg extracted by `7zz x LM\ Studio.app` and using the Finder, which invokes native handling (mounting and opening a finder and then copying by drag'n'drop):
[diff.txt](https://github.com/user-attachments/files/18383185/diff.txt)
That's off and I cannot tell, if we can do a smart thing to make it work. 

Anway: Insomnia.app seems to have had a similar challenge and they went as you can see [here](https://github.com/NixOS/nixpkgs/blob/a3c6ed7ad2649c1a55ffd94f7747e3176053b833/pkgs/by-name/in/insomnia/package.nix#L52). They are invoking `/usr/bin/hdiutil` for mounting the dmg and then copy the binary from there. I'm not a big fan of that, but it works. 

My proposed change (for darwin.nix):

```nix
  # LM Studio ships Scripts inside the App Bundle, which may be messed up by standard fixups
  dontFixup = true;

  # undmg doesn't support APFS and 7zz does break the xattr. Took that approach from https://github.com/NixOS/nixpkgs/blob/a3c6ed7ad2649c1a55ffd94f7747e3176053b833/pkgs/by-name/in/insomnia/package.nix#L52
  unpackCmd = ''
    echo "Creating temp directory"
    mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
    function finish {
      echo "Ejecting temp directory"
      /usr/bin/hdiutil detach $mnt -force
      rm -rf $mnt
    }
    # Detach volume when receiving SIG "0"
    trap finish EXIT
    # Mount DMG file
    echo "Mounting DMG file into \"$mnt\""
    /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt $curSrc
    # Copy content to local dir for later use
    echo 'Copying extracted content into "sourceRoot"'
    cp -a $mnt/LM\ Studio.app $PWD/
  '';
```

How do you feel about that?
