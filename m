From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nix-channel: do not set empty nix-path when disabling channels
Date: Sun, 14 Jul 2024 17:45:49 +0000
Message-ID: <323613.c2227425831@nixpkgs.nixlore.dev>
In-Reply-To: <323613@nixpkgs.nixlore.dev>
References: <323613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323613#issuecomment-2227425831
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk and I are making progress on a fix in Nix proper, and while I wish we could do just that, not this, and keep it simple, realistically NixOS has to deal with the buggy behavior for some time to come.
We can - later - make the warning conditional or tone it down depending on `config.nix.package.version`.

All that context aside, one small question.

> In this circumstance, Nix will now complain:
> 
> ```
> warning: Nix search path entry '/root/.nix-defexpr/channels' does not exist, ignoring
> warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
> ```
> 
> It is a little annoying, but also in a way reassuring.

Do I understand correctly that `NIX_PATH` is set to `""` by the configuration, and it would take for example `unset NIX_PATH` in a `shellHook` to cause these warnings to be printed?
That seems beneficial, because the intent of `unset NIX_PATH` is probably to ignore external `NIX_PATH` configuration such as system channels, and probably not "I don't care; use the system stuff", which is quite the opposite of what they probably want!
