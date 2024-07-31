From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 03:06:32 +0000
Message-ID: <330589.rc1697833008@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1697791893@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1697791893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1697833008
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
> @@ -2,9 +2,19 @@
> [...]
> +{ pname
> +, version
> +, src
> +, ...
> +}@args:
> +
> +{
>    buildPhase = ''

Update:

*Nixpkgs Reference Manual* states that

> However, typically one only wants to add some commands to a phase, e.g. by defining postInstall or preFixup, as skipping some of the default actions may have unexpected consequences.

https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases

IIUC, the statement means that one should typically use the pre- and post-attributes instead of overriding the whole phase. So, I would consider overriding the whole phase as a "use at your own risk" feature, even without additional warnings.
