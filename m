From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: Load config from /etc
Date: Sun, 18 May 2025 21:33:42 +0000
Message-ID: <408490.c2889223079@nixpkgs.nixlore.dev>
In-Reply-To: <408490@nixpkgs.nixlore.dev>
References: <408490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408490#issuecomment-2889223079
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like at least some things do not work without config file :crying_cat_face: 

```ShellSession
$ result-bin/bin/openssl ca
Using configuration from /etc/ssl/openssl.cnf
Can't open "/etc/ssl/openssl.cnf" for reading, No such file or directory
408795EE687F0000:error:80000002:system library:BIO_new_file:No such file or directory:crypto/bio/bss_file.c:67:calling fopen(/etc/ssl/openssl.cnf, r)
408795EE687F0000:error:10000080:BIO routines:BIO_new_file:no such file:crypto/bio/bss_file.c:75:
```

Compare to when config file is found:

```
$ OPENSSL_CONF=result/etc/ssl/openssl.cnf result-bin/bin/openssl ca
Using configuration from result/etc/ssl/openssl.cnf
Could not open file or uri for loading CA private key from ./demoCA/private/cakey.pem: No such file or directory
```
