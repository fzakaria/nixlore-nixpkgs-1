From: "billy4479" <billy4479@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-migrate 4.18.3 always panics
Date: Thu, 05 Jun 2025 17:05:51 +0000
Message-ID: <412215.c2945306867@nixpkgs.nixlore.dev>
In-Reply-To: <412215@nixpkgs.nixlore.dev>
References: <412215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412215#issuecomment-2945306867
X-GitHub-Login: billy4479
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I believe you are referring to
```
panic: failed to parse CA certificate.

goroutine 1 [running]:
github.com/snowflakedb/gosnowflake.readCACerts()
        github.com/snowflakedb/gosnowflake@v1.6.19/ocsp.go:881 +0x225
github.com/snowflakedb/gosnowflake.init.3()
        github.com/snowflakedb/gosnowflake@v1.6.19/ocsp.go:928 +0xf
```

If so, consider looking at
[#1279](https://github.com/golang-migrate/migrate/issues/1279#issuecomment-2905714815) in the upstream repo for more context.

It is a bug none the less.
