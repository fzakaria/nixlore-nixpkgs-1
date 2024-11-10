From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] palemoon-bin: 33.4.0.1 -> 33.4.1
Date: Sun, 10 Nov 2024 13:47:23 +0000
Message-ID: <354583.c2466743257@nixpkgs.nixlore.dev>
In-Reply-To: <354583@nixpkgs.nixlore.dev>
References: <354583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354583#issuecomment-2466743257
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think because it looks at `hydraPlatforms`:

https://github.com/NixOS/nixpkgs/blob/75d09da6967c6f81fa5ac28090d9672d4a34c445/pkgs/applications/networking/browsers/palemoon/bin.nix#L222

We're not "building" this on Hydra, because we're not allowed to redistribute the resulting binaries:

https://github.com/NixOS/nixpkgs/blob/75d09da6967c6f81fa5ac28090d9672d4a34c445/pkgs/applications/networking/browsers/palemoon/bin.nix#L212-L216
![image](https://github.com/user-attachments/assets/7e7f7da6-dab8-4e77-83b9-bfa64fae88aa)

This is strictly a "we offer the script, you do the downloading & modifications on your system" kinda deal, so having Hydra run this makes no sense.
