From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop fails to launch
Date: Fri, 26 Jan 2024 20:54:23 +0000
Message-ID: <283144.c1912683254@nixpkgs.nixlore.dev>
In-Reply-To: <283144@nixpkgs.nixlore.dev>
References: <283144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283144#issuecomment-1912683254
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I’ve had a very busy week with no time to tackle this issue before.

So, from my further analysis:

1. Electron has been updated from version 27 to version 28 in [this commit](https://github.com/NixOS/nixpkgs/commit/e862ac6b5ca280d3e41db71467f129839e47ee45). I have then tried to rollback to Electron 27 by having an overlay like:

    ```nix
    self: super:

    {
        element-desktop = super.element-desktop.override {
            electron = self.electron;
        };
    }
    ```
    Doing this removes the issue (I’ll keep this overlay as a temporary workaround in my config).

2. `strace -fp <pid-of-the-stucked-process>` gives me a lot of lines like this one:

    ```
    [pid 120545] write(1, "Unhandled exception Error: EIO: "..., 738) = -1 EIO (Input/output error)
    ```
    These lines do not appear when using Electron 27.

I was not able to use `electron-bin` for Electron 28, as it does not seem to be available in `nixpkgs`.
