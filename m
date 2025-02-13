From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: support bundler 2.6 checksums / make gemset.nix obsolete
Date: Thu, 13 Feb 2025 11:05:31 +0000
Message-ID: <372597.c2656250943@nixpkgs.nixlore.dev>
In-Reply-To: <372597@nixpkgs.nixlore.dev>
References: <372597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372597#issuecomment-2656250943
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thats what i ended up with, it even works with bundler 2.5 due to enablement of the checksum feature (based on CHECKSUMS section present)

https://github.com/nix-community/bundix/pull/119
```
diff -Naur a/lib/bundix/source.rb b/lib/bundix/source.rb
--- a/lib/bundix/source.rb
+++ b/lib/bundix/source.rb
@@ -108,6 +108,11 @@
     end

     def fetch_local_hash(spec)
+      if defined?(spec.source.checksum_store)
+        locked_spec = spec.source.checksum_store.to_lock(spec)
+        hash = Bundler::Checksum.from_lock(locked_spec, "").digest
+        return format_hash(hash) if hash
+      end
       spec.source.caches.each do |cache|
         path = File.join(cache, "#{spec.full_name}.gem")
         next unless File.file?(path)
```

```
  custombundix = pkgs.bundix.overrideAttrs (finalAttrs: previousAttrs: {
    patches = [ ./patches/bundix-checksums.patch ];
    dontBuild = false;
  });

  # IFD / import from derivation to make bundix postprocessing obsolete
  # IMPORTANT:
  #   in order to ensure build reliability, put the full file content into the shell block
  #   which defines the hash for the store path. Subsequent executions with the same content
  #   can get downloaded from substitutor
  gemlock = builtins.readFile ./../../../../../Gemfile.lock;
  gemsetfile = pkgs.runCommand "gemfile-lock-to-gemset"
    { buildInputs = [ custombundix ]; }
    ''
      touch Gemfile
      echo '${gemlock}' > Gemfile.lock
      bundix --gemset=$out
    '';

  ruby = pkgs.ruby;
  rubyEnv = pkgs.bundlerEnv {
    name = "xxxx";
    inherit ruby;
    gemdir = ./../../../../../.;
    gemset = import gemsetfile;
  };
```
