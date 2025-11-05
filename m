From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`nixos-rebuild_=E2=80=93use-remote-sudo`_prompts_me_for_a_p?= =?utf-8?q?assword_3_times?=
Date: Wed, 05 Nov 2025 12:49:35 +0000
Message-ID: <355746.c3491039593@nixpkgs.nixlore.dev>
In-Reply-To: <355746@nixpkgs.nixlore.dev>
References: <355746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355746#issuecomment-3491039593
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround that makes different sessions look the same to sudo.

```nix
  security.sudo.extraConfig = ''
    # Share per-user timestamp across shells
    Defaults timestamp_type=global
  '';
```

This allows a newly spawned shell to reuse the password entered in another shell, whether this can be considered secure depends on the security model adopted but I think it might be okay for personal VPS that just don't want to open ssh to the root user.
