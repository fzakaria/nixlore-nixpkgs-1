From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Thu, 23 Nov 2023 11:12:38 +0000
Message-ID: <267693.c1824242830@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1824242830
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: Also updated the release note, since the scope of the issue is now better understood:

- `wpa_supplicant.conf` was generated with mode `0640`, owned by `root:wheel` ;
- `/run/wpa_supplicant` is accessible to `userControlled.group` (when `userControlled.enable`) ;
- users in both `wheel` and `userControlled.group` (default to the same) can read `wpa_supplicant.conf`.
