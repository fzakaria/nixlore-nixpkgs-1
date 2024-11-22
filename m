From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nix-init: fix build on x86_64-darwin
Date: Fri, 22 Nov 2024 09:08:01 +0000
Message-ID: <358052.c2493259459@nixpkgs.nixlore.dev>
In-Reply-To: <358052@nixpkgs.nixlore.dev>
References: <358052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358052#issuecomment-2493259459
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > source = "git+https://github.com/rust-lang/cargo.git?rev=d585829270c758468b9fd20b2b7fd3d4f4557763#d585829270c758468b9fd20b2b7fd3d4f4557763"
       > source = "git+https://github.com/rust-lang/cargo.git?rev=d585829270c758468b9fd20b2b7fd3d4f4557763#d585829270c758468b9fd20b2b7fd3d4f4557763"
       >
       > ERROR: The Cargo.lock contains git dependencies
       >
       > This is currently not supported in the fixed-output derivation fetcher.
       > Use cargoLock.lockFile / importCargoLock instead.
       >
       For full logs, run 'nix-store -l /nix/store/n90srb5a5fhm5gic72qwn9i31gawm4iy-nix-init-0.3.2-vendor.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/8d4si6dsnl1k9l0k9g50y6kvm1jcsfbw-nix-init-0.3.2.drv' failed to build
```

Oh... is useFetchCargoVendor not available in current release-24.11? Sorry, I didn't check it :bow:
