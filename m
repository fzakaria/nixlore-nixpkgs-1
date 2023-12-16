From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Sat, 16 Dec 2023 21:20:27 +0000
Message-ID: <274129.c1858932530@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-1858932530
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But as far as I understand, `wrapGApp` only fixes shebangs, and if the code inside the script does something inappropriate it still needs to be patched manually. That's what the other extension does: its script internally does an `exec gjs` of which the path needs to be fixed.

The part about shebangs is incorrect, it does not touch shebangs at all – it creates a new executable file in place of the original one that invokes the original one with extra environment variables.

Notably, the new file on that path (the wrapper) will no longer be a JS file, which causes issues when the extension assumes the original file is a script and tries to execute `gjs path/to/file.js`,
