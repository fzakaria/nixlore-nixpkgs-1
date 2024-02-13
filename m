From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Tue, 13 Feb 2024 11:18:06 +0000
Message-ID: <287497.c1941267564@nixpkgs.nixlore.dev>
In-Reply-To: <287497@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#issuecomment-1941267564
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I change the code, is there some way for me to test if it builds on Darwin?

Push a commit and fetch it as a patch.

```nix
patches = [
  # Maybe fix build on Darwin
  # Remove when version > 1.2.2.1
  (fetchpatch {
    url = "https://gitlab.com/dev-nis/nis-one-click-backup-qt/-/commit/fbecc454871c79add00ff35d363b262d543cd2ed.patch";
    hash = "";
  })
];
```

(replace with the commit's rev, fill in hash based on the hash mismatch error)
