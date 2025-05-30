From: "Dev380" <Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Fri, 30 May 2025 20:39:02 +0000
Message-ID: <409254.rc2116605096@nixpkgs.nixlore.dev>
In-Reply-To: <409254.rc2115287638@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev> <409254.rc2115287638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#discussion_r2116605096
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nohang/package.nix b/pkgs/by-name/no/nohang/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    patchShebangs src
> +    substituteInPlace src/* --replace 'notify-send' '${libnotify}/bin/notify-send' --replace 'sudo' '${sudo}/bin/sudo'
> +  '';
> +
> +  buildInputs = [ python3 ];

I think the tool is just a [python script](https://github.com/hakavlad/nohang/blob/master/src/nohang) although it doesn't seem to have the .py extension...
