From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: The game no longer launches
Date: Wed, 08 Jan 2025 02:39:02 +0000
Message-ID: <370680.c2576590256@nixpkgs.nixlore.dev>
In-Reply-To: <370680@nixpkgs.nixlore.dev>
References: <370680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370680#issuecomment-2576590256
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I managed to get the game launching through a somewhat similar method. I manually edited the patched `.runner-unwrapped` ELF binary via hex editor to set the version requirements in the `.gnu.version_r` section to `WEAK`, and then used that as an `xdelta3` patch for the AM2R-Autopatcher-Linux program.

You can try it out on my branch [here](https://github.com/peeley/AM2R-Autopatcher-Linux/tree/use-openssl-1-1), like so (assuming you have a valid copy of AM2R 1.1):
```sh
$ ./patcher.sh -l -m -z AM2R_11.zip
$ nix-shell
$ ./am2r_1.5.5/runner
```

I'd love to use the patchelf option (it's way less error prone than the manual editing & patching of the binary), but development of the tool seems to have slowed quite a bit so there's no guarantee that branch will be merged anytime soon. I'll test that these changes work on other platforms/distributions, and then I can work on getting the fix upstream to the Autopatcher project if the patchelf PR hasn't been merged by then.
