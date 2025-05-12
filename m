From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: don't recommend using emulator for completions
Date: Mon, 12 May 2025 01:18:48 +0000
Message-ID: <406310.rc2083687181@nixpkgs.nixlore.dev>
In-Reply-To: <406310.patch.2cf25e711ce4@nixpkgs.nixlore.dev>
References: <406310@nixpkgs.nixlore.dev> <406310.patch.2cf25e711ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406310#discussion_r2083687181
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -99,17 +99,12 @@ failure. To prevent this, guard the completion generation commands.
> [...]
> -    ''
> -  );
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # using named fd
> +    installShellCompletion --cmd foobar \
> +      --bash <(${emulator} $out/bin/foobar --bash-completion) \
> +      --fish <(${emulator} $out/bin/foobar --fish-completion) \
> +      --zsh <(${emulator} $out/bin/foobar --zsh-completion)

You missed removing the emulator mentions here.
