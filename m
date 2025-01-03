From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use full pathnames in libraries
Date: Fri, 03 Jan 2025 14:17:59 +0000
Message-ID: <370526.c2569285926@nixpkgs.nixlore.dev>
In-Reply-To: <370526@nixpkgs.nixlore.dev>
References: <370526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370526#issuecomment-2569285926
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before:
```
$ cc -xc - -flat_namespace $(pkg-config blas --cflags --libs) <<< 'int main(void) { return 0; }' 
ld: file not found: @rpath/libquadmath.0.dylib for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
after:
```
$ cc -xc - -flat_namespace $(pkg-config blas --cflags --libs) <<< 'int main(void) { return 0; }' 
$ ./a.out
```
