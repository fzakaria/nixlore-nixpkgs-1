From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Mon, 16 May 2016 09:50:08 +0000
Message-ID: <327854.c2232712665@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232712665
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This belongs to nixpkgs, really, but let's leave it here.

The way we've always done this:
- we set the loader to an absolute path (that's the `ld-linux*.so*`),
- the usual short so-names are used, e.g. `libdl.so.2`, and they're searched in a list of absolute RPATHs coded into the ELFs;
- `$LD_LIBRARY_PATH` can be used to add directories where to search **before RPATH** (IIRC we use a nixpkgs-specific patch for the loader to change the priority here).

Recently there was a suggestion on ML to use absolute-path so-names instead of RPATH, but I've seen no code yet and I suspect that way might be (significantly) more complicated to implement than what we're doing nowadays.
