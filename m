From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Mon, 15 Jan 2024 07:20:04 +0000
Message-ID: <280826.c1891451800@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1891451800
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be solved by
> 
> ```nix
>     environment.systemPackages = with pkgs; [
>       # fix pcscd
>       pcscliteWithPolkit.out
>     ];
> ```

this works, thanks! but this is really unintuitive, given that `pcscd` is already adding the package to `environment.systemPackages`: https://github.com/NixOS/nixpkgs/blob/428544ae95eec077c7f823b422afae5f174dee4b/nixos/modules/services/hardware/pcscd.nix#L55

I am leaving this open as I believe a proper fix should be provided in the module itself.
