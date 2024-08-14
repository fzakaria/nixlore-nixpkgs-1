From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/pleroma: fix timeout
Date: Wed, 14 Aug 2024 22:48:37 +0000
Message-ID: <334688.c2290070260@nixpkgs.nixlore.dev>
In-Reply-To: <334688@nixpkgs.nixlore.dev>
References: <334688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334688#issuecomment-2290070260
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From failed ofborg run:
https://logs.ofborg.org/?attempt_id=49467058-feb0-420d-9795-7c2ad3cce214&key=nixos%2Fnixpkgs.334688
```text
pleroma # ++ cp /nix/store/8ajixz4nnhlf1rrwza0nxgbin8h1azjv-secrets.exs /var/lib/pleroma/secrets.exs
pleroma # cp: cannot create regular file '/var/lib/pleroma/secrets.exs': No such file or directory
```
there might be a race between creating `/var/lib/pleroma`(first run of systemd service) and running `provision-secrets`

Added `pleroma.wait_for_file("/var/lib/pleroma")` before `provision-secrets`
