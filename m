From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind fails to build on macOS
Date: Fri, 11 Apr 2025 19:23:48 +0000
Message-ID: <394843.c2797845041@nixpkgs.nixlore.dev>
In-Reply-To: <394843@nixpkgs.nixlore.dev>
References: <394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394843#issuecomment-2797845041
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, so the issue is then that [libdrm](https://github.com/NixOS/nixpkgs/blob/f675531bc7e6657c10a18b565cfebd8aa9e24c14/pkgs/by-name/li/libdrm/package.nix#L12C59-L12C73) is pulling valgrind, for darwin, whilst its actually not available there (its documented as available but [broken](https://github.com/NixOS/nixpkgs/blob/f675531bc7e6657c10a18b565cfebd8aa9e24c14/pkgs/development/tools/analysis/valgrind/default.nix#L160)). 
Not very sure what i can do here as portfolio maintainer.

You could override libdrm and explicitly disable valgrind there, that might fix it if no one else is pulling valgrind, but idk.
