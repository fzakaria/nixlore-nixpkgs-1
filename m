From: "gunbux" <gunbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: add optional dependencies for help and browser support
Date: Sun, 30 Mar 2025 14:07:33 +0000
Message-ID: <393339.rc2020168003@nixpkgs.nixlore.dev>
In-Reply-To: <393339.rc2018403890@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev> <393339.rc2018403890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339#discussion_r2020168003
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
> @@ -1,9 +1,18 @@
>  {
>    python3Packages,
>    withPlaywright ? false,
> +  withBrowser ? false,
> +  withHelp ? false,
> +  withOptional ? false,

When I do 

`nix build --expr 'with import ./. {}; aider-chat.withOptional { withBrowser = true; }' --impure`

aider seems to build with the correct dependencies regardless of what we have in package.nix. I tried just replacing package.nix with:

```nix
{
  python3Packages,
}:

  python3Packages.toPythonApplication python3Packages.aider-chat
```

and it builds just fine, making me believe these variables are completely redundant
