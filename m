From: "gunbux" <gunbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: add optional dependencies for help and browser support
Date: Sun, 30 Mar 2025 14:15:29 +0000
Message-ID: <393339.rc2020169720@nixpkgs.nixlore.dev>
In-Reply-To: <393339.patch.2164766ad2a5@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev> <393339.patch.2164766ad2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339#discussion_r2020169720
X-GitHub-Login: gunbux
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

```suggestion
{
  python3Packages,
}:

python3Packages.toPythonApplication python3Packages.aider-chat
```

Can someone sanity check that this works just fine?
