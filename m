From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: 0.9.29 -> 0.9.31
Date: Thu, 28 Mar 2024 23:44:47 +0000
Message-ID: <299789.r1967546930@nixpkgs.nixlore.dev>
In-Reply-To: <299789@nixpkgs.nixlore.dev>
References: <299789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299789#pullrequestreview-1967546930
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine on `aarch64-darwin` and correctly built rustls-ffi:

```
$ nix build .#cargo-c
$ readlink result
/nix/store/35nw5c5f0nhcc9mpigd2pwhxkra0ffzw-cargo-c-0.9.31
$ git clone --depth=1 git@github.com:rustls/rustls-ffi.git
loning into 'rustls-ffi'...
remote: Enumerating objects: 56, done.
remote: Counting objects: 100% (56/56), done.
remote: Compressing objects: 100% (54/54), done.
remote: Total 56 (delta 2), reused 29 (delta 0), pack-reused 0
Receiving objects: 100% (56/56), 116.09 KiB | 639.00 KiB/s, done.
Resolving deltas: 100% (2/2), done.
$ /nix/store/35nw5c5f0nhcc9mpigd2pwhxkra0ffzw-cargo-c-0.9.31/bin/cargo-cbuild cbuild
    Updating crates.io index
  Downloaded zeroize v1.7.0
  Downloaded rustls-pki-types v1.3.1
  Downloaded rustls-pemfile v2.1.1
  Downloaded getrandom v0.2.11
  Downloaded once_cell v1.19.0
  Downloaded log v0.4.21
  Downloaded rustls-webpki v0.102.2
  Downloaded libc v0.2.153
  Downloaded rustls v0.23.1
  Downloaded 9 crates (1.5 MB) in 0.79s
   Compiling libc v0.2.153
   Compiling cfg-if v1.0.0
   Compiling rustls-pki-types v1.3.1
   Compiling untrusted v0.9.0
   Compiling rustls v0.23.1
   Compiling once_cell v1.19.0
   Compiling zeroize v1.7.0
   Compiling rustls-ffi v0.13.0 (/Users/feuh/repos/rustls-ffi)
   Compiling base64 v0.21.5
   Compiling subtle v2.5.0
   Compiling log v0.4.21
   Compiling rustls-pemfile v2.1.1
   Compiling getrandom v0.2.11
   Compiling cc v1.0.83
   Compiling ring v0.17.5
   Compiling rustls-webpki v0.102.2
    Finished dev [unoptimized + debuginfo] target(s) in 12.34s
    Building pkg-config files
  Populating uninstalled header directory
 ```
 
Can't test much further than that, but for a regular version bump, this seems sufficient to me.

The 5001+ rebuilds aren't great, but not sure anything can be done about that.

Reviewed-by: iFreilicht <iFreilicht@users.noreply.github.com>
