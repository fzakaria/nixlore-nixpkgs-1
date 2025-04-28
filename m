From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Strict R headers in Bioconductor
Date: Mon, 28 Apr 2025 00:17:55 +0000
Message-ID: <400924.r2797785731@nixpkgs.nixlore.dev>
In-Reply-To: <400924@nixpkgs.nixlore.dev>
References: <400924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400924#pullrequestreview-2797785731
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

AnuFinder isn't building:

```
error: builder for '/nix/store/pq2h987nczyfmmmn0106wcjjrc1hixs9-r-AneuFinder-1.35.0.drv' failed with exit code 1;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/m2b8hbcdq4ixi2pvaxj0nvyz0vk3z8bc-AneuFinder_1.35.0.tar.gz
       > source root is AneuFinder
       > setting SOURCE_DATE_EPOCH to timestamp 1730232750 of file "AneuFinder/DESCRIPTION"
       > Running phase: patchPhase
       > substitute(): ERROR: file 'src/*.cpp' does not exist
```

The wildcard is quoted and hence isn't being expanded.
