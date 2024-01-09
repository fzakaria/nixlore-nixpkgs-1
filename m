From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: apply runpath setup hooks to non-executable ELF files
Date: Tue, 09 Jan 2024 13:34:03 +0000
Message-ID: <277213.c1883060957@nixpkgs.nixlore.dev>
In-Reply-To: <277213@nixpkgs.nixlore.dev>
References: <277213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277213#issuecomment-1883060957
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe

```
elfHasDynamicSection() {
    readelf -h "$1" >& /dev/null
}
```

would be a proper replacement for `elfHasDynamicSection`. I tried and on my platform (x86_64 Linux) it works with statically linked executables as well. The most permissive way would be to check that the first four bytes are the magic number of the ELF format, but I imagine `readelf` does a bit more when actually trying to read the elf header, and could detect malformed input (such as having only the four magic bytes of ELF and nothing else).

However, I believe the test here decides if we will proceed with patching the elf file using `patchelf`. Thus, if `patchelf` errors out on the elf file in the first place, it might not make sense to proceed with this files, and the current test is maybe more appropriate, even if more restrictive.
