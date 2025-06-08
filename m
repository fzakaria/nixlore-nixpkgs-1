From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sun, 08 Jun 2025 11:26:20 +0000
Message-ID: <414242.c2953967251@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2953967251
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So adding the check as proposed here would just... render the whole loop useless.

I don't see how this is the case. If I do this

```
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index c1fb190bbb0a..2dcca5ff8c3e 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -160,8 +160,12 @@ else
           fi

           for d in $(grep -Poz "dynamic-library-dirs:\s*\K .+\n" $packageConfDir/*|awk '{print $2}'|sort -u); do
+            echo "$d"
             if [[ -d "$d" ]]; then
+              echo "useful"
               find "$d" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;
+            else
+              echo "useless"
             fi
           done
           for f in $packageConfDir/*.conf; do
```

Then I get output like this:

```
ghc> ${pkgroot}/../lib/aarch64-osx-ghc-9.10.2
ghc> useless
ghc> /nix/store/0zk3kdbgkvmrq6zjn25x1y4yaxafv8zb-transformers-compat-0.7.2/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/10vr6xpspcy3hifzh2958d5028xls1bf-optparse-applicative-0.18.1.0/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/1rjffb98f2zzb8zzghv166xzk03cks7z-colour-2.3.6/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/5wpg66x35vi2bgc554x2ncizb7apfc87-ansi-terminal-1.1.2/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/7dkmynqhg4693qr449qh01vvyp1zwwfk-prettyprinter-1.7.1/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/8063ir9ghsmx4ys6cj13j1kglmwn5kgv-primitive-0.9.1.0/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/ca16wqd7jcrwz4dkm9940vybcl97931d-tasty-1.5.3/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/d3hi655iangm33ha9igx65xjv1c7hqab-splitmix-0.1.1/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/dbrcka341ypsyyphwkgxwwz1rmri4dkq-tagged-0.8.8/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/fwj54z8in0s1rifqiw64vsb2kvi0lhxh-ansi-terminal-types-1.1/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/hydalaha0whx63zkv2yiq9aj94nq8pqj-prettyprinter-ansi-terminal-1.1.3/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/m47mg4cr0q5hvyn6vha8dfqqp26hw88l-vector-0.13.2.0/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/mphrcbqhcbbwhnxcivviz7acgk4nav23-random-1.2.1.3/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
ghc> /nix/store/zq0bjnlcxqf5n5waf7bvgkqcpigsqny6-vector-stream-0.1.0.1/lib/ghc-9.10.2/lib/aarch64-osx-ghc-9.10.2-4198
ghc> useful
```

Maybe this is indeed useless for a reason I don't understand?
