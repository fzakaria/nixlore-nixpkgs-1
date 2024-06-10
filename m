From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-awatcher: init at 0.2.7
Date: Mon, 10 Jun 2024 16:53:24 +0000
Message-ID: <315864.rc1633555349@nixpkgs.nixlore.dev>
In-Reply-To: <315864.rc1633257386@nixpkgs.nixlore.dev>
References: <315864@nixpkgs.nixlore.dev> <315864.rc1633257386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315864#discussion_r1633555349
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-awatcher/Cargo.lock b/pkgs/by-name/aw/aw-awatcher/Cargo.lock

you can achieve the same thing by:

```nix
  cargoLock = {
    lockFile = src + "/Cargo.lock";
    outputHashes = {
      "aw-client-rust-0.1.0" = "sha256-fCjVfmjrwMSa8MFgnC8n5jPzdaqSmNNdMRaYHNbs8Bo=";
    };
  };
```

by doing this you'll use `Cargo.lock` from the upstream source and you can provide the git deps hashes. refer to: https://github.com/NixOS/nixpkgs/pull/316252/files#diff-8ac422c1d925671c1049e51f44d5fe3338fce5e9e1dce3fa0e7d1f6e3cfe1425R28
