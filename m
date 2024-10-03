From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package sm64coopdx
Date: Thu, 03 Oct 2024 10:13:50 +0000
Message-ID: <344305.c2391034260@nixpkgs.nixlore.dev>
In-Reply-To: <344305@nixpkgs.nixlore.dev>
References: <344305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344305#issuecomment-2391034260
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reviewed by:
```sh
$ wget https://github.com/ToxicBanana1/baserom.us.z64/raw/refs/heads/main/baserom.us.z64
$ nix-store --add-fixed sha256 baserom.us.z64
  [...] added path /nix/store/h7jbvsvas5h7gxfr90f8rxkc8455zp0z-baserom.us.z64

$ nix-build -A sm64ex -A sm64coopdx
$ ./result/bin/sm64coopdx  # launch the binaries and see that they both run

$ nix-store --delete --ignore-liveness /nix/store/h7jbvsvas5h7gxfr90f8rxkc8455zp0z-baserom.us.z64
$ rm baserom.us.z64
```

and checked the new maintainer info is consistent:
```sh
$ curl 'https://api.github.com/users/Shelvacu' | jq .id
  1731537
```
