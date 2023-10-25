From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 08:09:31 +0000
Message-ID: <263203.rc1371331871@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.f827f7ad7b8b@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.f827f7ad7b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1371331871
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -275,33 +275,38 @@ in
> [...]
> +
> +        # We want to place the tmpdirs for the wrappers to the parent dir.
> +        wrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers.XXXXXXXXXX)
> +        chmod a+rx "$wrapperDir"
> +
> +        ${lib.concatStringsSep "\n" mkWrappedPrograms}
> +
> +        if [ -L ${wrapperDir} ]; then

It's [recommended](https://stackoverflow.com/a/669486/96588) to use `[[` instead of `[` in Bash.
