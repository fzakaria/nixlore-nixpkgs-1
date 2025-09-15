From: "acobster" <acobster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: Add "Ignore Patterns" option to Syncthing folders
Date: Mon, 15 Sep 2025 23:05:39 +0000
Message-ID: <268282.c3294267937@nixpkgs.nixlore.dev>
In-Reply-To: <268282@nixpkgs.nixlore.dev>
References: <268282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268282#issuecomment-3294267937
X-GitHub-Login: acobster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use home-manager, as a workaround you can track a `.stignore` file in your Nix/home-manager repo and sync it to the target folder on `home-manager switch`:

```bash
echo "vendor" > path/to/home/config/dotfiles.stignore
```

In your home config:

```nix
{ pkgs, ... }:

{
  home.file."dotfiles/.stignore".source = ./dotfiles.stignore;
}
```

(I'd still support the more direct config option though.)
