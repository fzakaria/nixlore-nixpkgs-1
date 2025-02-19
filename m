From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Wed, 19 Feb 2025 11:36:22 +0000
Message-ID: <383115.c2668380293@nixpkgs.nixlore.dev>
In-Reply-To: <383115@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#issuecomment-2668380293
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm making progress. The reason it's failing for freenet is that fact that freenet has Gradle dependency verification turned on, including signature verification. I modified the setup hook to use `--write-verification-metadata sha256` which will only download artifacts and calculate their checksums locally. It will not download the signatures. That's why we're seeing removals of `.asc` entries in the diff I shared above.

Now in order to fix this I tried running `--write-verification-metadata pgp,sha256`. After this the the diff looks different. The `asc` entries are preserved. But there's a new problem. It now adds entries like the following at the top:

```json
"https:/": {
  "keys.openpgp": {
   "org/pks/lookup": "sha256-cevzjs9C1E3OhGqXcCHElP8SsEc3vmJgZAP7a+opfpk="
  },
  "keyserver.ubuntu": {
   "com/pks/lookup": "sha256-PwKyEeHMflcIm4ZiB9GhbI/JEgnzYKkNbnvyDZJrhcQ="
  },
  "pgp.mit": {
   "edu/pks/lookup": "sha256-RObs2mIBKF5DtQ1F3OYV+rzRfP7w/jJrlBgNWnTfe6k="
  },
```

This looks like the requests Gradle is making to the key servers in order to download signing keys. If this is included in the lock file, building the package fails because it tries to "download" https://keys.openpgp.org/pkgs/lookup which results in 404.

One way of fixing this would be using `jq` at the end of the generated `fetch-dep.sh` script to remove the entries ending with `pkgs/lookup`
again.

WDYT?
