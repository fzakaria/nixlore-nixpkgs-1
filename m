From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Mon, 21 Jul 2025 03:15:32 +0000
Message-ID: <262427.c3095100002@nixpkgs.nixlore.dev>
In-Reply-To: <262427@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#issuecomment-3095100002
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-FOD builds must not download from the internet under any circumstances.

> Bit strange, cause it works for me on my M4 Mac Studio, both with and without sandbox:
> 
> ```
> ❯ nix build --print-out-paths "github:nixos/nixpkgs/refs/pull/262427/merge#homebridge-config-ui-x"
> /nix/store/j7i1p4hzbmk1v1p231k9nfv3pdc3dyaw-homebridge-config-ui-x-4.78.1
> ```
> 
>  ```
> ❯ sudo nix build --sandbox --print-out-paths "github:nixos/nixpkgs/refs/pull/262427/merge#homebridge-config-ui-x"
> warning: $HOME ('/Users/fmoda3') is not owned by you, falling back to the one defined in the 'passwd' file ('/var/root')
> /nix/store/j7i1p4hzbmk1v1p231k9nfv3pdc3dyaw-homebridge-config-ui-x-4.78.1
> ```

This won’t work without `--rebuild`. Since you already built it once, Nix won’t try to build it again. So this isn’t testing the sandboxed build.

I don’t have any more context/knowledge than the above.
