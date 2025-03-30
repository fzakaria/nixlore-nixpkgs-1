From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: add optional dependencies for help and browser support
Date: Sun, 30 Mar 2025 16:06:13 +0000
Message-ID: <393339.rc2020191599@nixpkgs.nixlore.dev>
In-Reply-To: <393339.rc2020169720@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev> <393339.rc2020169720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339#discussion_r2020191599
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -1,9 +1,18 @@
> [...]
> +else if withBrowser then
> +  python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withBrowser
> +else if withHelp then
> +  python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withHelp
> +else if withOptional then
> +  python3Packages.toPythonApplication python3Packages.aider-chat.passthru.withOptional
>  else
>    python3Packages.toPythonApplication python3Packages.aider-chat

Actually i think the best UX is to make several variants of the package in all-packages.nix so that there is a
aider-chat-full or aider-chat-with-browser.

Then its really easy to test, you just build the different variants directly. I think the current ux is not optimal for discoverability.

Let me know if that doesnt make sense.
