From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: cancelling a rebuild with --target-host and --build-host
Date: Thu, 01 May 2025 17:52:35 +0000
Message-ID: <403269.c2845359418@nixpkgs.nixlore.dev>
In-Reply-To: <403269@nixpkgs.nixlore.dev>
References: <403269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403269#issuecomment-2845359418
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See https://stackoverflow.com/a/44354466 and https://bugzilla.mindrot.org/show_bug.cgi?id=1424. From what I understand, the OpenSSH server supports signals via messages, but the client does not. So it looks like the only way to avoid a PTY and still have signals available would be to use an ssh library instead of the regular `ssh` command. This would of course add a dependency and additional complexity.

My experience with this whole project is that OpenSSH is essentially broken for this kind of usage (basically automating a bunch of requests remotely). There are so many issues like this one that this is not fun, and every "fix" breaks another use case.

Depending on pseudo-TTY will cause other issues like this [one](https://github.com/NixOS/nixpkgs/issues/336967), and even then the only reason `nixos-rebuild` works with pseudo-TTYs is by sheer luck (basically it works right now because all process that we end up capturing the output only outputs what we actually need, this is true for `nix-copy-closure` but not for `nix copy`, and it is the reason `nixos-rebuild-ng` breaks).

I think one possible workaround is to kill the remote process manually. We already do some SSH clean-up because of the usage of Control Path, so it would only basically adding more logic to it. I will see if I can work in a PR.
