From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth: .so not working with PAM on aarch64-linux
Date: Mon, 06 Jul 2026 18:30:58 +0000
Message-ID: <386392.c4896309317@nixpkgs.nixlore.dev>
In-Reply-To: <386392@nixpkgs.nixlore.dev>
References: <386392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386392#issuecomment-4896309317
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is cleaner and works:

```
_final: prev:
prev.lib.optionalAttrs prev.stdenv.hostPlatform.isAarch64 {
  pam_ssh_agent_auth = prev.pam_ssh_agent_auth.overrideAttrs (old: {
    makeFlags = (old.makeFlags or [ ]) ++ [ "LD=$(CC)" ];
  });
}
```
