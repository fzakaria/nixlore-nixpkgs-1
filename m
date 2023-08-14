From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Mon, 14 Aug 2023 15:45:49 +0000
Message-ID: <327854.c2232712976@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232712976
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wrapper script is not an ideal solution.

Agreed, for exactly the reason you mentioned (subprocess) I just meant it's still better than the [suggested "solution"](https://github.com/NixOS/nixpkgs/issues/327854) above to manually unset LD_LIBRARY_PATH before calling a nix binary. That^ solution could, at minimum, be automated with wrappers.

> Setting `LD_LIBRARY_PATH` would break Ubuntu executables

I mean I don't disagree but setting the rpath means nix won't need/care about the LD_LIBRARY_PATH. We could have:
- nix binarys work (always, using rpath), Ubuntu binaries don't (when we set LD_LIBRARY_PATH for some non-nix reason)
- nix binarys don't work when we set LD_LIBRARY_PATH, and Ubuntu binaries don't work when we set LD_LIBRARY_PATH (current system)

Nix can't really control the Ubuntu binaries, so it seems like the rpath solution is still the way to go.
