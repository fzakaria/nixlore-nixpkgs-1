From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: bump package-build used by melpaBuild
Date: Sun, 06 Apr 2025 07:18:52 +0000
Message-ID: <394260.c2781280387@nixpkgs.nixlore.dev>
In-Reply-To: <394260@nixpkgs.nixlore.dev>
References: <394260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394260#issuecomment-2781280387
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke a `melpaBuild` call I had but looking again at the [wiki](https://wiki.nixos.org/wiki/Emacs) I was able to fix it by following their example more closely. From:

```
        (e.melpaBuild {
          pname = "direnv";
          version = "2023-09-02";
          src = flake-inputs.emacs-direnv;
          packageRequires = [ dash ];
        })
```

To:

```
        (e.melpaBuild {
          pname = "direnv";
          version = "0-unstable-2023-09-02";
          src = flake-inputs.emacs-direnv;
          packageRequires = [ dash ];
        })
```

N.B.: the `0-unstable-` prefix is now important, otherwise you get this error:

```
direnv> Copying files (->) and directories (=>)
direnv>   from /private/tmp/nix-build-direnv.drv-0/working/direnv/
direnv>   to /private/tmp/nix-build-direnv.drv-0/direnvybqZud/direnv-2023-09-02
direnv>     direnv.el -> direnv.el
direnv> Created direnv-2023-09-02.tar containing:
direnv>   direnv-2023-09-02/
direnv>   direnv-2023-09-02/direnv-pkg.el
direnv>   direnv-2023-09-02/direnv.el
direnv> /private/tmp/nix-build-direnv.drv-0/source
direnv> Running phase: installPhase
direnv> Parsing tar file...
direnv> Parsing tar file...done
direnv> Error: wrong-type-argument (arrayp nil)
direnv>   tar--describe-as-link(nil)
direnv>   tar--check-descriptor(nil)
direnv>   tar-get-file-descriptor("direnv-2023-09-02/direnv-2023-09-pkg.el")
direnv>   package-tar-file-info()
direnv>   (if (derived-mode-p 'tar-mode) (package-tar-file-info) (package-buffer-info))
direnv>   (let ((pkg-desc (if (derived-mode-p 'tar-mode) (package-tar-file-info) (package-buffer-info)))) (package-unpack pkg-desc) pkg-desc)
direnv>   elpa2nix-install-from-buffer()
....
```

The docs are already correct it's just more important now to follow them closely. Maybe this helps the next person googling this issue 👍 

Thanks for the maintenance of nix emacs
