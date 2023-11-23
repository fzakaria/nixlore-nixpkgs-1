From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Thu, 23 Nov 2023 09:40:52 +0000
Message-ID: <269401.c1824076506@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1824076506
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks like an upstream issue, do only some of your devices show up in blkid or lsblk with that UUID?

```bash
# blkid
...
/dev/sda: UUID="29ea4586-1f72-4227-8663-60e40f0e87c9" BLOCK_SIZE="512" UUID_SUB="60c90ab6-90b3-4c14-b3bf-4c41ee9907ba" TYPE="bcachefs"
/dev/sdb: UUID="29ea4586-1f72-4227-8663-60e40f0e87c9" BLOCK_SIZE="512" UUID_SUB="cefe3e33-6cf5-428b-b393-045390eb9fc1" TYPE="bcachefs"
/dev/sdc: UUID="29ea4586-1f72-4227-8663-60e40f0e87c9" BLOCK_SIZE="512" UUID_SUB="f2b325a6-e474-47c7-a3b4-2cddd4146251" TYPE="bcachefs"
```

> try `udevadm settle` before calling mount, or just use "/dev/sda:/dev/sdb"

`udevadm settle` doesn't work. "/dev/sda:/dev/sdb" does, but it wouldn't work in initrd, because the initrd currently only uses the first device (`/dev/sda` in this case)

Also, I'm wondering how a missing drive would be handled by bcachefs (I'd like for it to still be able to mount in a degraded state)
