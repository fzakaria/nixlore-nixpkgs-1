From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: link included executables by their resolved paths
Date: Thu, 03 Apr 2025 09:25:21 +0000
Message-ID: <395705.rc2026574620@nixpkgs.nixlore.dev>
In-Reply-To: <395705.rc2026535436@nixpkgs.nixlore.dev>
References: <395705@nixpkgs.nixlore.dev> <395705.rc2026535436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395705#discussion_r2026574620
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -127,7 +127,14 @@ runCommand (lib.appendToName "with-packages" emacs).name
>  
>              # Add the path to the search path list, but only if it exists

I think I see now what I don't like about the original comment: it's not really adding the path to the search path list, it's adding it to `$dest_path`, which is different. There is no actual modification of the shell's PATH list.

With that in mind, your code does not actually change the behavior already present, just adjusts its behavior for `bin`, as you mentioned.

But the comment is not precise enough for my liking. Let's leave at that for now, unless you have a better phrasing that you would like to propose, in order to make it a) more precise, and perhaps more importantly, b) it's intent more clearly stated.

(`# Ensure all needed files are available in the search path`, or something like that.)
