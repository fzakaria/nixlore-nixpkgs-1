From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Mon, 08 Apr 2024 16:15:31 +0000
Message-ID: <301180.c2043158820@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2043158820
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked at the outputs of a few different programs and didn't see anything out of place. As an example, here's `libcublas`:

On this PR:

```console
$ nix build --impure -L .#cudaPackages.libcublas^*
$ for f in result*; do echo "Looking at $f"; nix path-info -rSsh "./$f"; done
Looking at result
/nix/store/7n0mbqydcipkpbxm24fab066lxk68aqk-libunistring-1.1         	   1.7M	   1.7M
/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc        	 155.8K	 155.8K
/nix/store/rxganm4ibf31qngal3j3psp20mak37yy-xgcc-13.2.0-libgcc       	 155.8K	 155.8K
/nix/store/s32cldbh9pfzd9z82izi12mdlrw0yf8q-libidn2-2.3.7            	 352.7K	   2.1M
/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5             	  28.7M	  31.0M
/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib           	   8.7M	  39.8M
/nix/store/l8ylz3d598vm310zy5bg5mkd77ahjxwf-libcublas-12.2.5.6-lib   	 604.1M	 643.9M
/nix/store/8q4q9vl32hy63bmmdd2wc78zqn9wqc1x-libcublas-12.2.5.6-dev   	 549.9K	 644.5M
/nix/store/yynka8djck214kpjgwrvbnhw5ij46xsi-libcublas-12.2.5.6-static	 889.8M	 889.8M
/nix/store/m5774innl5b78vc8yg1jm1wq0fii6m4q-libcublas-12.2.5.6       	 499.2K	   1.5G
Looking at result-dev
/nix/store/7n0mbqydcipkpbxm24fab066lxk68aqk-libunistring-1.1      	   1.7M	   1.7M
/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc     	 155.8K	 155.8K
/nix/store/rxganm4ibf31qngal3j3psp20mak37yy-xgcc-13.2.0-libgcc    	 155.8K	 155.8K
/nix/store/s32cldbh9pfzd9z82izi12mdlrw0yf8q-libidn2-2.3.7         	 352.7K	   2.1M
/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5          	  28.7M	  31.0M
/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib        	   8.7M	  39.8M
/nix/store/l8ylz3d598vm310zy5bg5mkd77ahjxwf-libcublas-12.2.5.6-lib	 604.1M	 643.9M
/nix/store/8q4q9vl32hy63bmmdd2wc78zqn9wqc1x-libcublas-12.2.5.6-dev	 549.9K	 644.5M
Looking at result-lib
/nix/store/7n0mbqydcipkpbxm24fab066lxk68aqk-libunistring-1.1      	   1.7M	   1.7M
/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc     	 155.8K	 155.8K
/nix/store/rxganm4ibf31qngal3j3psp20mak37yy-xgcc-13.2.0-libgcc    	 155.8K	 155.8K
/nix/store/s32cldbh9pfzd9z82izi12mdlrw0yf8q-libidn2-2.3.7         	 352.7K	   2.1M
/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5          	  28.7M	  31.0M
/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib        	   8.7M	  39.8M
/nix/store/l8ylz3d598vm310zy5bg5mkd77ahjxwf-libcublas-12.2.5.6-lib	 604.1M	 643.9M
Looking at result-static
/nix/store/yynka8djck214kpjgwrvbnhw5ij46xsi-libcublas-12.2.5.6-static	 889.8M	 889.8M
```

On `master`:

```console
$ nix build --impure -L .#cudaPackages.libcublas^*
$ for f in result*; do echo "Looking at $f"; nix path-info -rSsh "./$f"; done
Looking at result
/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc        	 155.8K	 155.8K
/nix/store/rxganm4ibf31qngal3j3psp20mak37yy-xgcc-13.2.0-libgcc       	 155.8K	 155.8K
/nix/store/7n0mbqydcipkpbxm24fab066lxk68aqk-libunistring-1.1         	   1.7M	   1.7M
/nix/store/s32cldbh9pfzd9z82izi12mdlrw0yf8q-libidn2-2.3.7            	 352.7K	   2.1M
/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5             	  28.7M	  31.0M
/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib           	   8.7M	  39.8M
/nix/store/gk7iybbaak978qr2kchzbzpg5alkkxza-libcublas-12.2.5.6-lib   	 604.1M	 643.9M
/nix/store/9bq0574rddqfk8acd429m2p8ywc4fr03-libcublas-12.2.5.6-dev   	 549.9K	 644.5M
/nix/store/fq4qmlz74j8l3yf56vby7j5121sjfhz2-libcublas-12.2.5.6-static	 889.8M	 889.8M
/nix/store/7d3lkvaqvjf3765zmvznmkkn5wrkjmdk-libcublas-12.2.5.6       	 499.2K	   1.5G
Looking at result-dev
/nix/store/7n0mbqydcipkpbxm24fab066lxk68aqk-libunistring-1.1      	   1.7M	   1.7M
/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc     	 155.8K	 155.8K
/nix/store/rxganm4ibf31qngal3j3psp20mak37yy-xgcc-13.2.0-libgcc    	 155.8K	 155.8K
/nix/store/s32cldbh9pfzd9z82izi12mdlrw0yf8q-libidn2-2.3.7         	 352.7K	   2.1M
/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5          	  28.7M	  31.0M
/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib        	   8.7M	  39.8M
/nix/store/gk7iybbaak978qr2kchzbzpg5alkkxza-libcublas-12.2.5.6-lib	 604.1M	 643.9M
/nix/store/9bq0574rddqfk8acd429m2p8ywc4fr03-libcublas-12.2.5.6-dev	 549.9K	 644.5M
Looking at result-lib
/nix/store/7n0mbqydcipkpbxm24fab066lxk68aqk-libunistring-1.1      	   1.7M	   1.7M
/nix/store/a2fqd5k8ymb2cadb5awp5b90a5m8acln-gcc-13.2.0-libgcc     	 155.8K	 155.8K
/nix/store/rxganm4ibf31qngal3j3psp20mak37yy-xgcc-13.2.0-libgcc    	 155.8K	 155.8K
/nix/store/s32cldbh9pfzd9z82izi12mdlrw0yf8q-libidn2-2.3.7         	 352.7K	   2.1M
/nix/store/ddwyrxif62r8n6xclvskjyy6szdhvj60-glibc-2.39-5          	  28.7M	  31.0M
/nix/store/c2yb135iv4maadia5f760b3xhbh6jh61-gcc-13.2.0-lib        	   8.7M	  39.8M
/nix/store/gk7iybbaak978qr2kchzbzpg5alkkxza-libcublas-12.2.5.6-lib	 604.1M	 643.9M
Looking at result-static
/nix/store/fq4qmlz74j8l3yf56vby7j5121sjfhz2-libcublas-12.2.5.6-static	 889.8M	 889.8M
```

It may be surprising that the `dev` output has a dependency on `lib`, but that's because it has the `pkgconfig` files and so a dependency is introduced that way.
