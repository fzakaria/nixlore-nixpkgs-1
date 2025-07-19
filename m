From: "skoove" <skoove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: floorp sometimes crashes when navigating youtube
Date: Sat, 19 Jul 2025 23:01:23 +0000
Message-ID: <418473.c3092618246@nixpkgs.nixlore.dev>
In-Reply-To: <418473@nixpkgs.nixlore.dev>
References: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473#issuecomment-3092618246
X-GitHub-Login: skoove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for anyone that is fine with building floorp from source and want it to function:

add this input to your inputs
```nix
    floorp-disable-lto = {
      url = "github:NixOS/nixpkgs?ref=pull/422814/head";
    };
```
set floorp package to the one from that input

```nix
programs.floorp.enable = true;
programs.floorp.package = inputs.floorp-disable-lto.legacyPackages.x86_64-linux.floorp;
```
