From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc-ut: package ut dictionary
Date: Tue, 23 Apr 2024 23:22:21 +0000
Message-ID: <296035.c2073645462@nixpkgs.nixlore.dev>
In-Reply-To: <296035@nixpkgs.nixlore.dev>
References: <296035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296035#issuecomment-2073645462
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: packaging dictionaries independently it's awkward for a number of reasons. 

The most obvious being https://dumps.wikimedia.org/jawiki/ only keeps data for the last three months while the release cycle is six months, so builds that miss the binary cache (e.g. from overlays) will inevitably break on stable NixOS.

Packaging each dictionary (other than [mozcdic-ut-personal-name](https://github.com/utuhiro78/mozcdic-ut-personal-names/), which does not come with a build script in `src` like the other dictionaries) is possible if a bit tedious. One problem is that all of the dictionaries are coupled to the contents of [src/data/dictionary_oss/id.def](https://github.com/google/mozc/blob/master/src/data/dictionary_oss/id.def) on mozc's master branch through the "mozc id", which is the row index of the first occurance of " 名詞,一般,". See [utuhiro78/merge-ut-dictionaries](https://github.com/utuhiro78/merge-ut-dictionaries/blob/main/src/remove_duplicate_ut_entries.rb)'s `remove_duplicate_ut_entries.rb`.

```ruby
url = "https://raw.githubusercontent.com/google/mozc/master/src/data/dictionary_oss/id.def"
id_mozc = URI.open(url).read.split(" 名詞,一般,")[0]
id_mozc = id_mozc.split("\n")[-1]
```

This value was recently changed from `1847` to `1843` by https://github.com/google/mozc/commit/8121eb870b66f26256995b42f069c9f4a8788953 updating the mozc internal dictionaries, which needs to be propagated to each dictionary (see https://github.com/utuhiro78/mozcdic-ut-personal-names/pull/3). Ideally, this value would be computed from the actual version of mozc packaged with nixpkgs and overwritten in each dictionary. Practically, I'm not sure the value of a reproducibly built dictionary is worth all this maintenance hassle.

Instead, I recommend following the recipe of https://github.com/NixOS/nixpkgs/pull/189728 and simply `fetchurl`'ing a fully built dictionary file from a maintainer-controlled url and appending this to `dictionary00.txt`. The dictionary could be updated, say, every year or so and the build script be maintained in or out of tree (which is essentially what [utuhiro78/merge-ut-dictionaries](https://github.com/utuhiro78/merge-ut-dictionaries) is anyways).
