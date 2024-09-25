From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protontricks: 1.11.1 -> 1.12.0
Date: Wed, 25 Sep 2024 19:56:26 +0000
Message-ID: <343068.rc1775919620@nixpkgs.nixlore.dev>
In-Reply-To: <343068.rc1767675950@nixpkgs.nixlore.dev>
References: <343068@nixpkgs.nixlore.dev> <343068.rc1767675950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343068#discussion_r1775919620
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdf/default.nix b/pkgs/development/python-modules/vdf/default.nix
> @@ -13,17 +15,30 @@ buildPythonPackage rec {
> [...]
>      mock
>      pytestCheckHook
>    ];
> +
>    pythonImportsCheck = [ "vdf" ];
>  
> +  # The default python updater doesn't work because pygls doesn't use
> +  # GitHub releases, only tags

Oh wow sorry, I just realized that I forgot to update `pygls` -> `vdf` when I copied it over from a comment I had in `pygls`. 

It's been removed in `pygls` since https://github.com/kira-bruneau/nur-packages/commit/d81992809fc9b5db932bda72e457af2acf062361#diff-6d296d0fb813abdd80dbe3349fc25d7a0afbb784bf97a50f6228e1af4e6e0b29L57-L60.

I updated the comment to this instead:
```nix
  # Use nix-update-script instead of the default python updater
  # The python updater requires GitHub releases, but vdf only uses tags
```
