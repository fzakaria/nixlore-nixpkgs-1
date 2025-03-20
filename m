From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: use lsblk -npo PARTN to identify partition for sd-card expansion
Date: Thu, 20 Mar 2025 16:04:35 +0000
Message-ID: <390183.c2740968132@nixpkgs.nixlore.dev>
In-Reply-To: <390183@nixpkgs.nixlore.dev>
References: <390183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390183#issuecomment-2740968132
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to bump this and add some additional context from `lsblk --help`:

```
MAJ:MIN  major:minor device number
...
PARTN  partition number as read from the partition table
```

I still don't understand the exact circumstances the minor device number does not equal the partition number, but I've definitely hit them and this modification finds the correct number in either circumstance.
