From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: --sudo --ask-sudo-password fails with sudo-rs
Date: Mon, 06 Jan 2025 17:01:33 +0000
Message-ID: <371156.c2573525821@nixpkgs.nixlore.dev>
In-Reply-To: <371156@nixpkgs.nixlore.dev>
References: <371156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371156#issuecomment-2573525821
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the reason that `nixos-rebuild-ng` needs to disable the password prompt? (I.e., if we simply accept `--prompt=` in sudo-rs but ignore it, will that fix this problem?)

The reason we need to disable the prompt is because we are injecting the password via stdin. If we don't disable the prompt, it basically shows a very confusing (for the user) message:
```
[sudo] password for <user>:
[sudo] password for <user>:
```
Possible multiple times since we call each command in a separate SSH session, and in this case there is no `sudo` cache.

> there might be other authentication modules than passwords, and a PAM module may be more chatty so `--prompt=` doesn't completely silence all PAM prompts anyway, e.g. `pam_pkcs11` will send messages like "Smartcard authentication starting" that are not part of the prompt

I don't think this is what `--prompt` promises and it is a non-issue. `--prompt` is about, AFAIK, the password prompt. We can still show other `sudo` messages without issue.

> Note that with original sudo, modifying the sudo prompt doesn't require any particular privileges.

I am not sure why this is an issue. There are multiple ways that if you have the power to run commands for the user that could cause security issues already, e.g.: you can just simulate a sudo prompt and capture the user password (this is what `nixos-rebuild-ng` does, but with a non-nefarious use case). Having the flag `--prompt` is not a security issue at all.
