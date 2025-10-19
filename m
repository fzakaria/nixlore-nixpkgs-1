From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fvwm3: shebangs in python scripts are improperly modified
Date: Sun, 19 Oct 2025 05:57:42 +0000
Message-ID: <410493.c3419241293@nixpkgs.nixlore.dev>
In-Reply-To: <410493@nixpkgs.nixlore.dev>
References: <410493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410493#issuecomment-3419241293
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this myself, the last few lines of the logs are (https://hydra.nixos.org/build/307342548/nixlog/1)

```
patching script interpreter paths in /nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0
/nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0/libexec/fvwm3/1.1.0/FvwmPerl: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl -w"
/nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0/bin/fvwm-convert-2.6: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl"
/nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0/bin/fvwm-perllib: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl"
/nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0/bin/fvwm-menu-xlock: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl"
/nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0/bin/fvwm-menu-directory: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl"
stripping (with command strip and flags -S -p) in  /nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0/libexec /nix/store/1089l132bnx8vhcsnhjhcwdcd4h8l2f5-fvwm3-1.1.0/bin
Rewriting #!/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl to #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11
Rewriting #!: to #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11
Rewriting #!/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl to #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11
Rewriting #!: to #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11
Rewriting #!/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl to #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11
Rewriting #!/nix/store/nxw1xxfxkd6bm570nb6gv0g6pghp7i4c-perl-5.40.0/bin/perl to #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11
```

The first half looks like customary shebang patching.  The second appears to be https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh

For the latter,

*  It is trying to rewrite the Perl shebang to Python, which is clearly wrong.
*  It is trying to rewrite `#!:` to a Python shebang, which appears correct.
*  None of these rewrites seem to actually be applied; the end result has the shebangs still all as on the left.

This is as far as I've gotten.
