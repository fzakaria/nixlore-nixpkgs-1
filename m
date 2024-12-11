From: "Schwanzskala" <Schwanzskala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade relies on deprecated functionality for flakes
Date: Wed, 11 Dec 2024 21:31:03 +0000
Message-ID: <349734.c2537234943@nixpkgs.nixlore.dev>
In-Reply-To: <349734@nixpkgs.nixlore.dev>
References: <349734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349734#issuecomment-2537234943
X-GitHub-Login: Schwanzskala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently use this for automatic updates:

```
system.autoUpgrade = {
  enable = true;
  flake = inputs.self.outPath;
  flags = [
    "--recreate-lock-file"
    "--no-write-lock-file"
    "-L" # print build logs
  ];
  dates = "03:00";
};
```

The `nix build` flag `--recreate-lock-file` is also  deprecated.

But if I understand correctly, the suggested new `nixos-rebuild` flag `--update-all-inputs` (option 3) should also cover this, right?
