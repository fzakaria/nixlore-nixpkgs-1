From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: normcap doesn't work correctly on aarch64-darwin
Date: Sat, 02 Nov 2024 09:27:46 +0000
Message-ID: <353029.c2452933366@nixpkgs.nixlore.dev>
In-Reply-To: <353029@nixpkgs.nixlore.dev>
References: <353029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353029#issuecomment-2452933366
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the issue is, but by looking at the derivation, this seems to be incorrect.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/no/normcap/package.nix#L66-L72

`xcb` platform plugin is being forced for all platforms - should be `cocoa` for Darwin hosts.

Running it also confirms it's trying to use `xcb`:

![image](https://github.com/user-attachments/assets/e8e8371f-5906-4f4d-8f50-68baabd4240c)
