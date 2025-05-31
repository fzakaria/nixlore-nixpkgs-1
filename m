From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libplacebo: fails to compile shader on vulkan
Date: Sat, 31 May 2025 10:31:23 +0000
Message-ID: <412382.c2924903019@nixpkgs.nixlore.dev>
In-Reply-To: <412382@nixpkgs.nixlore.dev>
References: <412382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412382#issuecomment-2924903019
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone is looking for an easy overlay, you can use this:

      mpv-unwrapped = prev.mpv-unwrapped.override {
        libplacebo = final.libplacebo-mpv;
      };
      libplacebo-mpv =
        let
          version = "7.349.0";
        in
        prev.libplacebo.overrideAttrs (old: {
          inherit version;
          src = prev.fetchFromGitLab {
            domain = "code.videolan.org";
            owner = "videolan";
            repo = "libplacebo";
            rev = "v${version}";
            hash = "sha256-mIjQvc7SRjE1Orb2BkHK+K1TcRQvzj2oUOCUT4DzIuA=";
          };
        });

This will keep the new version of libplacebo for other programs like VLC.
