From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: burpsuite: Get a fully working embedded chromium
Date: Thu, 05 Feb 2026 19:33:56 +0000
Message-ID: <351081.c3855792717@nixpkgs.nixlore.dev>
In-Reply-To: <351081@nixpkgs.nixlore.dev>
References: <351081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351081#issuecomment-3855792717
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, this is what burpsuite is doing with chrome:
1. lookup the chromium.properties in the jar to get the Chrome Version
2. Extract the chromium-linux64-VERSION.zip to ~/.BurpSuite/burpbrowser/VERSION
3. Start Chromium from there with flags

We can for example make it so that the Version is always 1 with this:
```nix
patchedJar =
    pkgs.runCommand "burpsuite-patched.jar"
      {
        nativeBuildInputs = [
          jdk
          unzip
        ];
      }
      ''
        mkdir work
        cd work

        jar xf ${src}

        sed -i 's/^\([^=]*=\).*/\11/' chromium.properties

        for f in chromium-*-*.zip; do
          mv "$f" "$(echo "$f" | sed 's/-[^-]*\.zip$/-1.zip/')"
        done

        jar cfm $out META-INF/MANIFEST.MF .
      '';
```

But I haven't found a way to replace chromium with the nixpkgs Version, chromium it just crashes instantly if I try that and starting it
