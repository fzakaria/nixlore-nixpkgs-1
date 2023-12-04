From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soft-serve is embedding nix paths that don't get upgraded
Date: Mon, 04 Dec 2023 21:23:30 +0000
Message-ID: <272128.c1839500163@nixpkgs.nixlore.dev>
In-Reply-To: <272128@nixpkgs.nixlore.dev>
References: <272128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272128#issuecomment-1839500163
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper is created in the package 

```nix
  postInstall = ''
    # Soft-serve generates git-hooks at run-time.
    # The scripts require git and bash inside the path.
    wrapProgram $out/bin/soft \
      --prefix PATH : "${lib.makeBinPath [ git bash ]}"
  '';
```

but unfortunately the versioned wrapper expires, ~~even if it's very simple and probably hasn't changed between versions~~ (edit: I misread, it's not a shell wrapper, it's an updated binary, so versions will matter)
