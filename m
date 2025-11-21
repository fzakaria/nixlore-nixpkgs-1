From: "alexkirsz" <alexkirsz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: fails to start at aarch64-linux
Date: Fri, 21 Nov 2025 08:32:48 +0000
Message-ID: <295363.c3561969252@nixpkgs.nixlore.dev>
In-Reply-To: <295363@nixpkgs.nixlore.dev>
References: <295363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295363#issuecomment-3561969252
X-GitHub-Login: alexkirsz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same issue recently. The proposed fix above works, but since it slows down image builds, it's not ideal in a development setup.

After a bit of back and forth, Gemini came up with this solution, which solves the issue on a case-by-case basis.

```nix
systemd.services.fix-iptables-case-hack = {
  description = "Workaround for Nix macOS case hack in iptables";
  # Run before k3s (and network setup) tries to use iptables
  before = [ "k3s.service" "network-pre.target" ];
  wantedBy = [ "multi-user.target" ];
  serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = true;
  };
  path = [ pkgs.util-linux pkgs.coreutils ];
  script = ''
      IPTABLES_LIB="${pkgs.iptables}/lib/xtables"
      MANGLED_FILE="$IPTABLES_LIB/libxt_mark.so~nix~case~hack~1"

      if [ -e "$MANGLED_FILE" ]; then
        echo "Detected Nix case hack. Creating corrected copy of xtables."

        WORK_DIR="/run/xtables-fix"

        # Clean up previous run if it exists to avoid stale state
        rm -rf "$WORK_DIR"
        mkdir -p "$WORK_DIR"

        # COPY the files instead of symlinking.
        # This prevents the "Too many levels of symbolic links" error
        # because the files in WORK_DIR are now physical files, not pointers
        # to the directory we are about to hide with the bind mount.
        cp -a "$IPTABLES_LIB/." "$WORK_DIR/"

        # Create the missing symlink locally within our temp dir
        # pointing to the copied mangled file.
        ln -sf "libxt_mark.so~nix~case~hack~1" "$WORK_DIR/libxt_mark.so"

        # Mount our fixed directory over the read-only store path
        mount --bind "$WORK_DIR" "$IPTABLES_LIB"
      fi
  '';
```
