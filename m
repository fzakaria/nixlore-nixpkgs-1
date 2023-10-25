From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _0xproto: init at 1.300
Date: Wed, 25 Oct 2023 14:43:49 +0000
Message-ID: <263351.rc1371891943@nixpkgs.nixlore.dev>
In-Reply-To: <263351.r1697557204@nixpkgs.nixlore.dev>
References: <263351@nixpkgs.nixlore.dev> <263351.r1697557204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263351#discussion_r1371891943
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ohxproto/default.nix b/pkgs/data/fonts/ohxproto/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-RanIMf9P2lFOF3kJS6jMlh/X6jttofbHSqFUJxWSqKk=";
> +  };
> +
> +  dontConfigure = true;
> +  dontPatch = true;
> +  dontBuild = true;
> +  dontFixup = true;
> +  doCheck = false;

Maybe we could avoid disabling all of these phases? I think it's better to leave them as they are in case anyone needs to override them. AFAIK, they shouldn't mess up anything, unless there are any broken tests (but that isn't the case here right?).
