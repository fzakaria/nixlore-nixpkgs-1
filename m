From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csdevkit: Failed to build
Date: Sat, 21 Jun 2025 00:30:09 +0000
Message-ID: <418521.c2993192796@nixpkgs.nixlore.dev>
In-Reply-To: <418521@nixpkgs.nixlore.dev>
References: <418521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418521#issuecomment-2993192796
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is indeed related to that, I was aware of this incoming problem however I wasn't able to make a PR yet, in the PR to update libxml, someone posted a workaround I plan to try. I'll edit it here so people can find it more easily.

Workaround originally mentioned in https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108:

```nix
(runCommand "libxml2-fake-old-abi" {} ''
  mkdir -p "$out/lib"
  ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/lib/libxml2.so.2"
'')
```
You can `.override` the libxml used by the VSCode extension with that while I don't push this same fix in a PR to nixpkgs.
