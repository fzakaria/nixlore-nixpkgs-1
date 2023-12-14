From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Thu, 14 Dec 2023 15:56:07 +0000
Message-ID: <274129.c1856107139@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-1856107139
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik this comes from the GNOME 45 extensions upgrade that removes this bit https://github.com/NixOS/nixpkgs/commit/fc495aea1faba0c33055011ec6df963571717684#diff-a93586f7df89823a97c3e23088ceca4e124bc952d9f38d0f6522b58689ab0f34L100-L107

~~Will quickly test and report back~~
Right, so patching that solves half the issue, but now there's some wrapper weirdness going on here due to the `wrapGApp` bit as the shebang isn't correctly set from `#!/usr/bin/env -S gjs -m`:
`ding.js`
```js
...
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:
...
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
....
```
`.ding.js-wrapped`
```js
#!/nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4/bin/env -S  -m
```
