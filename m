From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: link included executables by their resolved paths
Date: Thu, 03 Apr 2025 09:49:46 +0000
Message-ID: <395705.rc2026621410@nixpkgs.nixlore.dev>
In-Reply-To: <395705.patch.93561e675dd6@nixpkgs.nixlore.dev>
References: <395705@nixpkgs.nixlore.dev> <395705.patch.93561e675dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395705#discussion_r2026621410
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -125,9 +125,18 @@ runCommand (lib.appendToName "with-packages" emacs).name
>              local origin_path=$2
>              local dest_path=$3
>  
> -            # Add the path to the search path list, but only if it exists
> +            # Add the path to the search path list, but only if it exists.
> +            # Executables in /bin are linked by their resolved paths, the rest of
> +            # the dirs - as is.

Sorry, I'll try to explain better what I expect:

A good comment should not explain the code. If that's needed, then the code should be refactored.

A good comment need to explain the _why_.

So, in this case (put yourself in the shoes of someone that reads this code+comment in the future), _why_ does `bin` require special treatment?

If you manage to answer that, then the comment is worth it, otherwise is just something that is redundant at best and can become distracting/misleading (if it ever becomes un-synced from the code in the future), at worst.

Does this make sense to you?

Sorry again for the back and forth.
