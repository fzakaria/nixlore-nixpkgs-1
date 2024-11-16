From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox{,-beta,-devedition,-esr-128}-unwrapped: split into separated files
Date: Sat, 16 Nov 2024 20:42:22 +0000
Message-ID: <289404.c2480804309@nixpkgs.nixlore.dev>
In-Reply-To: <289404@nixpkgs.nixlore.dev>
References: <289404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289404#issuecomment-2480804309
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

I don't know if this is related but I get this error now:

```
        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: function 'anonymous lambda' called with unexpected argument 'pipewireSupport'
┃        at /nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source/pkgs/applications/networking/browsers/firefox/packages/firefox.nix:1:1:
┃             1| {
┃              | ^
┃             2|   stdenv,

```

The error is related to this line in my config:

```
        package = (pkgs.wrapFirefox (pkgs.firefox-unwrapped.override { pipewireSupport = true; }) { });
```
