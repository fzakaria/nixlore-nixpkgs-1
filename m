From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana on aarch64-darwin
Date: Thu, 07 Mar 2024 07:49:55 +0000
Message-ID: <273998.c1982800083@nixpkgs.nixlore.dev>
In-Reply-To: <273998@nixpkgs.nixlore.dev>
References: <273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273998#issuecomment-1982800083
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 If I just add the darwin cache for yarn, it fails at:

Edit: I tried this on https://github.com/NixOS/nixpkgs/pull/292997

```
 > Building subPackage ./pkg/cmd/grafana
       > pkg/tsdb/mssql/mssql.go:22:2: cannot find module providing package github.com/microsoft/go-mssqldb: import lookup disabled by -mod=vendor
       > pkg/tsdb/mssql/mssql.go:23:2: cannot find module providing package github.com/microsoft/go-mssqldb/azuread: import lookup disabled by -mod=vendor
```

Which is the same issue as reported by OP. To solve this, I had used `proxyVendor = true;`. When I use this, the `go-modules` no longer has the `github.com/microsoft\~nix\~case\~hack\~1`, but there is `github.com/microsoft` and `github.com/!microsoft`.  I am guessing `proxyVendor` somehow works around the case-insensitivity problem.
