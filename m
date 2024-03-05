From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 05 Mar 2024 12:30:21 +0000
Message-ID: <288644.rc1512748551@nixpkgs.nixlore.dev>
In-Reply-To: <288644.rc1489977645@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.rc1489977645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1512748551
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluta/ZLUDA-cargo.lock.patch b/pkgs/by-name/zl/zluta/ZLUDA-cargo.lock.patch

You could avoid formatting it as a patch by
```
cargoLock.lockFile = ./Cargo.lock;
postPatch = "ln -s ${./Cargo.lock} Cargo.lock";
```
(It's [mentioned](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file) a few paragraphs above.)
