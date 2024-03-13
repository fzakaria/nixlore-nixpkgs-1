From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Wed, 13 Mar 2024 17:17:07 +0000
Message-ID: <295557.c1995053088@nixpkgs.nixlore.dev>
In-Reply-To: <295557@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#issuecomment-1995053088
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 build [fails](https://logs.ofborg.org/?key=nixos/nixpkgs.295557&attempt_id=ce8f9618-c02a-4560-8acd-b83c9490dc47)

```
error: output '/nix/store/rh4fmn3k232k3j4vmxnr5fxkd4qpd8g3-stdenv-bootstrap-tools' is not allowed to refer to the following paths:
         /nix/store/cii11dfrz126yb3d03aqyahwq3fanl1g-libobjc-11.0.0
```
perhaps i shouldn't have deleted these lines:
```
sed -i -e 's|/nix/store/.*/libobjc.A.dylib|@executable_path/../libobjc.A.dylib|g' \
          $out/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation.tbd
```

(though `@executable_path/../libobjc.A.dylib` doesn't seem correct. if `@excecutable_path` is in $out/bin this should read `@executable_path/../lib/libobjc.A.dylib`). I like using `@loader_path` but not sure what that resolves to in a tbd file. the `install-name` is listed as `/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation`
