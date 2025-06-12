From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Thu, 12 Jun 2025 01:26:04 +0000
Message-ID: <413095.c2964705111@nixpkgs.nixlore.dev>
In-Reply-To: <413095@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#issuecomment-2964705111
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds 

> I have no idea how to review the produced artifacts. Everything is gathered into `$out/else` and you have explicitly removed anything that makes this useful as a traditional library. Should this be distributed with nixpkgs? Can you explain and document how this might be used?

The other artifacts are in fact not needed for normal use. What PureData will actually load are the shared libraries and the .pd files.

On Nix, you can use them with `pkgs.puredata-with-plugins`.

For example, from my Home Manager config:

```nix
home.packages = [ (pkgs.puredata-with-plugins [ pkgs.zexy pkgs.cyclone ]) ];
```

Then, when running puredata, you’ll add a `declare -lib else`, and you’ll see it loaded. There are many other puredata plugins in nixpkgs. Examples: `helmholtz`, `timbreid`, `maxlib`, `zexy`, `gem`, `puremapping`, `cyclone`, `mrpeach`.
