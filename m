From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: 5.3.0 -> 6.0.1
Date: Wed, 04 Dec 2024 17:52:19 +0000
Message-ID: <361181.c2518145533@nixpkgs.nixlore.dev>
In-Reply-To: <361181@nixpkgs.nixlore.dev>
References: <361181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361181#issuecomment-2518145533
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know how to fix this build issue?:
```
cp: cannot stat '/nix/store/kr2svmhylbmrysp5w488h22n2ynzv811-xdelta3-rs-50d63cd/xdelta3/xdelta3/py-compile': No such file or directory
```

The problem is that the vendored Rust dependency (a git repository, not a crate) contains a [symlink to nowhere](https://github.com/jmacd/xdelta/blob/0525275fe4b553a10f38e455d30c60dc6ed9b45d/xdelta3/py-compile), but I do not know how to override this.
