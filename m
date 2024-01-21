From: "MCJack123" <MCJack123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccemux: mark broken (download fails hash validation)
Date: Sun, 21 Jan 2024 20:00:03 +0000
Message-ID: <272193.rc1461091744@nixpkgs.nixlore.dev>
In-Reply-To: <272193.rc1415150587@nixpkgs.nixlore.dev>
References: <272193@nixpkgs.nixlore.dev> <272193.rc1415150587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272193#discussion_r1461091744
X-GitHub-Login: MCJack123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ccemux/default.nix b/pkgs/applications/emulators/ccemux/default.nix
> @@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
>      license = licenses.mit;
>      maintainers = with maintainers; [ CrazedProgrammer viluon ];
> +    broken = true; # download of CCEmuX-cct.jar fails hash validation

~~Upstream doesn't do version control on binaries AFAIK. The maintainer will have to be on top of version bumps to avoid this issue from happening. I don't use Nix, so I don't know if this is an option (probably isn't), but it may also be necessary to skip checking hashes to avoid breakages between updates.~~

Disregard this, I've been corrected.
