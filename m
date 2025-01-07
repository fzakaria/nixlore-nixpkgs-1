From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: The game no longer launches
Date: Tue, 07 Jan 2025 01:52:04 +0000
Message-ID: <370680.c2574240049@nixpkgs.nixlore.dev>
In-Reply-To: <370680@nixpkgs.nixlore.dev>
References: <370680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370680#issuecomment-2574240049
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peeley I was able to get it to run.

It requires a patched version of patchelf: https://github.com/chitao1234/patchelf

There is a PR open for it here: https://github.com/NixOS/patchelf/pull/564 but it is not added yet.

```shell
# Clear all symbol versioning in the binary
for s in $(objdump -T .runner-unwrapped | grep OPENSSL | awk '{ print $6; }'); do
    echo "Patching $s"
    patchelf .runner-unwrapped --clear-symbol-version $s
done
# Remove any needed version for the library as well
patchelf --remove-needed-version libcurl.so OPENSSL_1.0.0 .runner-unwrapped
```

I'm sure some of this could be done at least in the AM2R-Autopatcher-Linux
