From: "vasilevp" <vasilevp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot-mono: Couldn't find a valid ICU package installed on the system
Date: Tue, 13 May 2025 16:59:04 +0000
Message-ID: <393332.c2877302260@nixpkgs.nixlore.dev>
In-Reply-To: <393332@nixpkgs.nixlore.dev>
References: <393332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393332#issuecomment-2877302260
X-GitHub-Login: vasilevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @corngood, I saw this line mentioned in your logs:
>    368944:     /nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib/libicuuc.so.76: error: symbol lookup error: undefined symbol: u_strlen (fatal)

I'm also getting this after doing `LD_DEBUG=files dotnet --info 2>&1 | grep icu`. The problem is that all `libicuuc.so` files have `u_strlen_<version>`, in this case `u_strlen_76`, but no `u_strlen`. I tried different versions of `icu` and this is always the case.

Could that be the problem, or is it just a red herring?
