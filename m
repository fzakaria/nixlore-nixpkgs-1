From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Fri, 28 Jun 2024 12:38:39 +0000
Message-ID: <288931.c2196816584@nixpkgs.nixlore.dev>
In-Reply-To: <288931@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#issuecomment-2196816584
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  "This PR does not cleanly list package outputs after merging."
> 
> How do I fix that? I can't seem to find a clear explanation of this.

There's an error:
> error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "system" at /home/intj/.cache/nixpkgs-review/pr-288931-2/nixpkgs/pkgs/by-name/ch/choose-gui/package.nix:1, did you mean "mystem", "systemc" or "systemd"?'


Emphasis on:

`Function called without required argument "system"`

Use `stdenv.hostPlatform.system` (or other better option from there). Like:

> stdenv.hostPlatform.parsed.cpu.arch
