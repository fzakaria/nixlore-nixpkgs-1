From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 5.2.0 -> 6.0.1
Date: Tue, 17 Oct 2023 19:58:53 +0000
Message-ID: <261203.c1767077585@nixpkgs.nixlore.dev>
In-Reply-To: <261203@nixpkgs.nixlore.dev>
References: <261203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261203#issuecomment-1767077585
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim After this merge, `zkg` and `zeekctl` also become available through the PATH, but the `zkg` and `zeekctl` are missing their dependencies. I would very much like to see that these packages work and also, maybe if `zkg` works, the corresponding standalone package should be dropped. I suspect that the standalone-zkg nixpkg would conflict with this now.

So far, I've got `zeekctl` to work by just adding `python3` to the `buildInputs`, but I still have some issues with `zkg`.

zkg error message:
```bash
error: zkg failed to import one or more dependencies:

* GitPython:        https://pypi.org/project/GitPython
* semantic-version: https://pypi.org/project/semantic-version

If you use 'pip', they can be installed like:

     pip3 install GitPython semantic-version

Also check the following exception output for possible alternate explanations:

ModuleNotFoundError: No module named 'git'
```
