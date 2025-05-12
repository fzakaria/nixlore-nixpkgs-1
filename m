From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.diagrams: missing png images
Date: Mon, 12 May 2025 19:00:41 +0000
Message-ID: <406527.c2873686195@nixpkgs.nixlore.dev>
In-Reply-To: <406527@nixpkgs.nixlore.dev>
References: <406527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406527#issuecomment-2873686195
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How much space do the 2000 PNGs take up? Hydra has an output limit that will cause the build to fail if the final package exceeds it.

Looking at a recent working derivation, they total 28 Mb.

```
$ du -hs /nix/store/3kfy9pq3hnyzw5dr6sk932qnjzyrn2g0-python3.12-diagrams-0.23.4/lib/python3.12/site-packages/resources
28M	/nix/store/3kfy9pq3hnyzw5dr6sk932qnjzyrn2g0-python3.12-diagrams-0.23.4/lib/python3.12/site-packages/resources

$ fd --full-path -E png /nix/store/3kfy9pq3hnyzw5dr6sk932qnjzyrn2g0-python3.12-diagrams-0.23.4/lib/python3.12/site-packages/resources | wc -l 
1920
```
