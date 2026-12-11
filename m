From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: fix reproducibility
Date: Fri, 11 Dec 2026 21:59:37 +0000
Message-ID: <600577.r6307279806@nixpkgs.nixlore.dev>
In-Reply-To: <600577@nixpkgs.nixlore.dev>
References: <600577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600577#pullrequestreview-6307279806
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211215937.kwLsIOcziQ7ib5GPJ3mx20gn9v4JWAXFhQHcaNLW8ko@z>

Changes requested.

```
error: derivation '/nix/store/7d0pyhn5zfqkfypj8ssfc6nfqyh3jgmv-github-linguist-9.7.0.drv' may not be deterministic: output "/nix/store/jcd5j2bd2daqla9vd73pdg5djbdy7rww-github-linguist-9.7.0" differs from "/nix/store/jcd5j2bd2daqla9vd73pdg5djbdy7rww-github-linguist-9.7.0.check"
```
`samples_data.rb` is still not reproducible:
```
...
│ │ │ │ │ │ │ │ │   --- /nix/store/jcd5j2bd2daqla9vd73pdg5djbdy7rww-github-linguist-9.7.0/lib/ruby/gems/3.4.0/gems/github-linguist-9.7.0/lib/linguist/samples_data.rb
│ │ │ │ │ │ │ │ ├── +++ /nix/store/jcd5j2bd2daqla9vd73pdg5djbdy7rww-github-linguist-9.7.0.check/lib/ruby/gems/3.4.0/gems/github-linguist-9.7.0/lib/linguist/samples_data.rb
│ │ │ │ │ │ │ │ │ @@ -1328,53 +1328,55 @@
│ │ │ │ │ │ │ │ │       "glide.lock",
│ │ │ │ │ │ │ │ │       "pixi.lock",
│ │ │ │ │ │ │ │ │       "yarn.lock"],
│ │ │ │ │ │ │ │ │     "cURL Config" => [".curlrc"],
│ │ │ │ │ │ │ │ │     "crontab" => ["crontab"],
│ │ │ │ │ │ │ │ │     "nanorc" => [".nanorc", "nanorc"]},
│ │ │ │ │ │ │ │ │   "vocabulary" =>
│ │ │ │ │ │ │ │ │ -  {"&" => 729,
│ │ │ │ │ │ │ │ │ -   "(" => 734,
│ │ │ │ │ │ │ │ │ -   ")" => 746,
│ │ │ │ │ │ │ │ │ -   "=" => 4209,
│ │ │ │ │ │ │ │ │ +  {"#" => 9,
│ │ │ │ │ │ │ │ │     ";" => 4176,
│ │ │ │ │ │ │ │ │ +   "()" => 740,
│ │ │ │ │ │ │ │ │ +   "=" => 4209,
│ │ │ │ │ │ │ │ │     "." => 796,
│ │ │ │ │ │ │ │ │ +   "(" => 734,
│ │ │ │ │ │ │ │ │ +   ")" => 746,
│ │ │ │ │ │ │ │ │     "," => 770,
│ │ │ │ │ │ │ │ │ -   "))" => 747,
│ │ │ │ │ │ │ │ │ -   "()" => 740,
│ │ │ │ │ │ │ │ │     "+" => 762,
│ │ │ │ │ │ │ │ │ -   "<>" => 4206,
│ │ │ │ │ │ │ │ │ -   "|" => 24898,
│ │ │ │ │ │ │ │ │ -   "COMMENT\"\"\"" => 5404,
│ │ │ │ │ │ │ │ │ +   "())" => 741,
│ │ │ │ │ │ │ │ │ +   "_" => 11952,
│ │ │ │ │ │ │ │ │     "COMMENT//" => 5417,
│ │ │ │ │ │ │ │ │     "*" => 755,
│ │ │ │ │ │ │ │ │ +   "|" => 24898,
│ │ │ │ │ │ │ │ │ +   "&" => 729,
│ │ │ │ │ │ │ │ │ +   "))" => 747,
│ │ │ │ │ │ │ │ │     "/" => 3550,
│ │ │ │ │ │ │ │ │     "////////////////" => 3553,
│ │ │ │ │ │ │ │ │     "-" => 777,
│ │ │ │ │ │ │ │ │     "NULL" => 8740,
│ │ │ │ │ │ │ │ │     ">" => 4221,
│ │ │ │ │ │ │ │ │ +   "COMMENT\"\"\"" => 5404,
│ │ │ │ │ │ │ │ │     "COMMENT(*" => 5410,
...
```
