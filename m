From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules should not set environment variables to executable names available in $PATH
Date: Tue, 14 May 2024 14:04:34 +0000
Message-ID: <311207.c2110333417@nixpkgs.nixlore.dev>
In-Reply-To: <311207@nixpkgs.nixlore.dev>
References: <311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311207#issuecomment-2110333417
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When updating system using `nixos-rebuild switch` or `nixos-rebuild test`, environment variables usually are not being updated in running processess and user sessions, and in order for them to be updated, a session relog or system restart would need to happen.
> 
> Thus, environement variables could contain outdated store path (or even non existing store paths after `nix-collect-garbage --delete-old`), and that's the reason why nix store paths should not be used in environment variables and be actively discouraged.

This I agree with. We should never put Nix store paths into session env vars.

> Executable names should not be used in environemt variables too, expected to be always available in PATH. For example, using `nix-shell --pure --keep EDITOR` where `EDITOR` environment variable is `nvim`, may make some software (like ranger file manager) that rely on this variable fail to run executable.

This I do not agree with. Discovering executables via `$PATH` is a standard unix mechanism and we should not break it.

`nix-shell --pure`'s explicit purpose is to unset env vars such as `$PATH`. If the env var was set to an absolute path like you suggest, commands ran inside `nix-shell --p nvim -I nixpkgs=... --keep EDITOR` would still use editor from the system which I think breaks the principle of least surprise as I'd expect it to use nvim from the shell here. IMHO it is also expected behaviour for software dependant on `$PATH` to break if `$PATH` is mangled; that's how it should work.

The difference between the absolute path and exe name is forcing the usage of the system instance of the editor vs. using the one from the current context. Unless we have a very good reason to force the system instance, I think we should do the normal thing and use `$PATH`.

***

I'd like to bracket out removing nix store paths from session variables from this issue as it should be uncontroversial. Direct references have no place in a context that may outlive the reference's target; everyone who has used a systems programming language knows that.

There is some nuance on what to replace the store path reference with though: Whether you should use `$PATH` or an absolute path to the sw bin instead of the store path depends on whether the referenced program should sensibly be available globally or only concerns certain isolated components. In the latter case, an absolute path should be preferred, in the former the exe name.
  
For instance, fcitx should probably not be available in the gloabl `$PATH` and not be changed depending on `$PATH` context as it's more or less a component of the desktop session and should probably not change when entering a nix shell.  
As a counter example, the disnix client should be in the `$PATH` as it's supposed to be invoked by the user and also taken from `$PATH` as the user may want to be able to override it.  
(Disclaimer: I am making assumptions about these two components here.)
