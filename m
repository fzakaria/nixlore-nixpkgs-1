From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 03 Jul 2024 09:42:23 +0000
Message-ID: <322573.c2205586662@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2205586662
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things are changing pretty fast here, so I'll just make a note that I had a mistake in my previous input regarding the location of `miniflare` - it needs to go here:

```
cp -r packages/miniflare $out/lib/packages
```

I also had to include the `templates` directory so now I have this block (which contains the correct `miniflare` content from above):

```
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/lib $out/lib/packages/wrangler
    cp -r node_modules $out/lib
    cp -r packages/wrangler/bin $out/lib/packages/wrangler
    cp -r packages/wrangler/wrangler-dist $out/lib/packages/wrangler
    cp -r packages/wrangler/node_modules $out/lib/packages/wrangler
    cp -r packages/wrangler/templates $out/lib/packages/wrangler
    cp -r packages/miniflare $out/lib/packages
    cp $wranglerScript $out/bin/wrangler
    chmod a+x $out/bin/wrangler
    substituteInPlace $out/bin/wrangler --replace-warn /bin/sh ${pkgs.bash}/bin/sh
    substituteInPlace $out/bin/wrangler --replace-warn WRANGLER_PATH $out 
  '';
```

With this, I can log in, list dbs, list deployments, make a deployment and prob do most stuff regarding API interaction.

The outstanding issue for me is running `wrangler dev` - there is an issue with bringing in a version of `workerd-linux-64` which assumes dynamic linking...

![image](https://github.com/NixOS/nixpkgs/assets/540360/b0da5266-99f1-4c0d-98e3-1a272717f062)

Another thing which is not v cool about this approach is the amount of space consumed:

![image](https://github.com/NixOS/nixpkgs/assets/540360/f7456bb5-93cc-4a91-9c8e-d6cf3bee4eed)
