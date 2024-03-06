From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Wed, 06 Mar 2024 02:19:06 +0000
Message-ID: <284010.c1979958246@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1979958246
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay so, there is a bit of a disconnect here.
> 
> Upstream (Zed Industries, currently macOS only):
> 
>     * ships Zed.app bundle
> 
>     * has a menu entry for installing a CLI helper `zed` to PATH
> 
> 
> Nix (regardless of host OS):
> 
>     * `nix run` expects there to be an executable whose name == `pname` or specified by the `mainProgram` attribute
> 
>     * everything under `$out/bin` is placed in PATH
> 
>     * no .app bundle is generated (AFAIK)
> 
>     * no idea what this implies for the CLI helper -- technically it is unnecessary on Linux to begin with
> 
> 
> I think we'll have to see what upstream plans to do, given that they have not even really begun thinking about Linux packaging.

Then, focus on this PR, if the derivation is about compile Zed from source, why talk about the bundle .app of the official distribution?, then for Mac better to create a derivation that only download the official .app bundle and patch the executables right?
