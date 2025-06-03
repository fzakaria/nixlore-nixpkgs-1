From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth: .so not working with PAM on aarch64-linux
Date: Tue, 03 Jun 2025 12:20:57 +0000
Message-ID: <386392.c2934979287@nixpkgs.nixlore.dev>
In-Reply-To: <386392@nixpkgs.nixlore.dev>
References: <386392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386392#issuecomment-2934979287
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upgrading to 25.05 I am having this issue as well. I was able to find a fix / workaround for it

```
    fixupPhase = ''
      patchelf --add-needed ${prev.libgcc}/lib/libgcc_s.so.1 $out/libexec/pam_ssh_agent_auth.so
    '';
```
(see https://github.com/pSub/configs/blob/master/nixos/server/overlays/pam_ssh_agent_auth.nix for the complete code)

However, calling patchelf directly does not look like a good solution. I tried many variants listed in this email-thread (https://releases.nixos.org/nix-dev/2013-October/011891.html), but none of those worked for me.
