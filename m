From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-manual: in document html links broken when reading local
Date: Thu, 13 Mar 2025 07:30:16 +0000
Message-ID: <388528.c2720230099@nixpkgs.nixlore.dev>
In-Reply-To: <388528@nixpkgs.nixlore.dev>
References: <388528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388528#issuecomment-2720230099
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected from the bad commit a76c90c333b8618e8f79c417f6ebb1b980625e7d (master when I started) to the good commit ebe2788eafd539477f83775ef93c3c7e244421d3 (nixos-24.11 when I started).

My previous run with first parent was done manually:
~~~sh
git bisect start --first-parent a76c90c333b8618e8f79c417f6ebb1b980625e7d ebe2788eafd539477f83775ef93c3c7e244421d3
nix build ".#nixpkgs-manual"
elinks result/share/doc/nixpkgs/manual.html
# the select a link in elinks and see if it works
~~~

I have now improvised a small shell script that seems to check the same and was able to run fully automated git bisect with the same result:
~~~sh
git bisect start --first-parent a76c90c333b8618e8f79c417f6ebb1b980625e7d ebe2788eafd539477f83775ef93c3c7e244421d3
git bisect run sh -c 'nix build ".#nixpkgs-manual" && [ $(elinks -dump result/share/doc/nixpkgs/manual.html | grep "file:///.*manual.html" -c ) -gt 1000 ] && [ $(elinks -dump result/share/doc/nixpkgs/manual.html | grep "file:///.*index.html" -c) -eq 0 ]'
~~~

I am currently in the process of running the same bisect without firsts parent but I expect that this will take a long time.
