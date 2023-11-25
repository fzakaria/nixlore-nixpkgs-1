From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {mcrypt,libmcrypt}: fix build on darwin
Date: Sat, 25 Nov 2023 19:05:56 +0000
Message-ID: <269600.c1826399910@nixpkgs.nixlore.dev>
In-Reply-To: <269600@nixpkgs.nixlore.dev>
References: <269600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269600#issuecomment-1826399910
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269600` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mcrypt
- steghide

  1 package built:

- libmcrypt

mcrypt:
```sh
mcrypt.gaa:109:3: error: call to undeclared function 'mcrypt_license'; ISO C99 and later do not support implicit function declarations...
```
steghide:
```sh
./SampleValue.h:170:40: error: no template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?
struct SampleValuesEqual : public std::binary_function<SampleValue*, SampleValue*, bool> {
                                  ~~~~~^~~~~~~~~~~~~~~
                                       __binary_function
```
