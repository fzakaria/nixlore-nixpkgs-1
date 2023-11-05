From: "aehlig" <aehlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: 1.2.1 -> 1.2.2
Date: Sun, 05 Nov 2023 09:13:53 +0000
Message-ID: <264198.c1793681012@nixpkgs.nixlore.dev>
In-Reply-To: <264198@nixpkgs.nixlore.dev>
References: <264198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264198#issuecomment-1793681012
X-GitHub-Login: aehlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @clkamp Maybe the hash was wrong in the first place?

It was wrong, and I can also explain where the wrong hash came from. Readding the `postFetch` ...
```
diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 60bd485e601b..b258439e2037 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
     owner = "just-buildsystem";
     repo = "justbuild";
     rev = "v${version}";
+    postFetch = ''
+      rm -rf $out/test/end-to-end/targets $out/test/end-to-end/TARGETS
+    '';
     sha256 = "sha256-R7+R4CYVBpj5fzbjvwMxy0kXJehN7mCQdpWEgW4qCvY=";
   };
```
... also fixes the build. I guess, @clkamp you _first_ updated the upstream reference and hash, and only _afterwards_ removed the `postFetch` that is no longer needed thanks to https://github.com/just-buildsystem/justbuild/commit/302c994ba3342a3227178ab9e86704bfdff29ffc

Now that we understand where die difference in the hashes came from (and that nothing suspicious is going on), I suggest to simply update the hash to the reported one, i.e., `sha256-2gW/GCGc1+0znJ1UqoJJ/rTAOciSZGuEymTWgYyrOTk=`. @clkamp @Ma27 what do you think?
