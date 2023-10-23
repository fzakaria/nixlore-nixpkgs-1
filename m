From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip and fetchurl hash differs for the same file
Date: Mon, 23 Oct 2023 11:08:30 +0000
Message-ID: <262786.c1774956981@nixpkgs.nixlore.dev>
In-Reply-To: <262786@nixpkgs.nixlore.dev>
References: <262786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262786#issuecomment-1774956981
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comment in the file where `fetchzip` is defined:

```
# This function downloads and unpacks an archive file, such as a zip
# or tar file. This is primarily useful for dynamically generated
# archives, such as GitHub's /archive URLs, where the unpacked content
# of the zip file doesn't change, but the zip file itself may
# (e.g. due to minor changes in the compression algorithm, or changes
# in timestamps).
```

So, the difference appears to be intentional, as `fetchurl` hashes the zip file, whereas `fetchzip` hashes the contents after unpacking.
