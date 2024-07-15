From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Mon, 15 Jul 2024 13:19:38 +0000
Message-ID: <278925.c2228489299@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2228489299
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimal `melpaBuild` equivalent is

```nix
  e.melpaBuild {
    pname = "foo";
    version = "0-unstable-2024-07-15";
    # version = "20240715.0"; # if your Nixpkgs is old
    src = builtins.toFile "foo.el" ''
      ;;; foo.el ---
      (defun foo-three () 3) (provide 'foo)
    '';
  };
```

The first line (file header) `;;; foo.el ---` is needed by `melpaBuild` to generate `foo-pkg.el`.

If `trivialBuild` works well for your use case, then there is no need to switch to `melpaBuild`.  `melpaBuild` is still a good fit for "normal" packages.
