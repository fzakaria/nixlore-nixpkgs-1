From: "FacepalmMute" <FacepalmMute@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth: .so not working with PAM on aarch64-linux
Date: Tue, 17 Mar 2026 18:49:17 +0000
Message-ID: <386392.c4077258961@nixpkgs.nixlore.dev>
In-Reply-To: <386392@nixpkgs.nixlore.dev>
References: <386392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386392#issuecomment-4077258961
X-GitHub-Login: FacepalmMute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue in 25.11 and solved it with this workaround:
```
  nixpkgs.overlays = [
    (final: prev: {
      pam_ssh_agent_auth = prev.pam_ssh_agent_auth.overrideAttrs (old: {
        postFixup =
          (old.postFixup or "")
          + ''
            ${prev.patchelf}/bin/patchelf \
              --add-needed libgcc_s.so.1 \
              --add-rpath ${prev.stdenv.cc.cc.lib}/lib \
              $out/libexec/pam_ssh_agent_auth.so
          '';
      });
    })
  ];
```
