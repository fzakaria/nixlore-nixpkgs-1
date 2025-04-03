From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: link included executables by their resolved paths
Date: Thu, 03 Apr 2025 09:11:47 +0000
Message-ID: <395705.rc2026550253@nixpkgs.nixlore.dev>
In-Reply-To: <395705.rc2026535436@nixpkgs.nixlore.dev>
References: <395705@nixpkgs.nixlore.dev> <395705.rc2026535436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395705#discussion_r2026550253
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -127,7 +127,14 @@ runCommand (lib.appendToName "with-packages" emacs).name
>  
>              # Add the path to the search path list, but only if it exists

Precisely; I was thinking of maybe adding something along those lines:
`# Note that bin is handled differently because foo…`
Alternatively, maybe we can drop the comment altogether.
Or not.
(Just worried of possible de-sync between the comment and the actual code, which can become problematic).
What do you think?
