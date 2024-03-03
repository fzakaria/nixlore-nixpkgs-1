From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Sun, 03 Mar 2024 22:55:22 +0000
Message-ID: <282022.r1913135132@nixpkgs.nixlore.dev>
In-Reply-To: <282022@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#pullrequestreview-1913135132
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A couple notes.

1. If `boot.initrd.supportedFilesystems = ["ext4"];` (for example) is not set, `systemd-gpt-auto-generator` will fail to find the root file system. That's a sharp edge, and one that almost made me believe that the thing didn't work.
2. I had to edit the disk earlier in order to set the correct GUID (`sgdisk --typecode=2:4F68BCE3-E8CD-4DB1-96E7-FBCAF984B709 /dev/nvme3n1`) as the type of the partition wasn't right at my initial format time. That's a sharp edge.
3. I note this in the logs from this boot:
```
Mar 03 14:46:35 zebul systemd-gpt-auto-generator[577]: Failed to chase block device, ignoring: No such file or directory
Mar 03 14:46:35 zebul systemd-gpt-auto-generator[577]: Probed fstype 'ext4' on partition /dev/disk/by-diskseq/1-part2.
Mar 03 14:46:35 zebul systemd-gpt-auto-generator[577]: Reading EFI variable /sys/firmware/efi/efivars/LoaderDevicePartUUID-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f.
Mar 03 14:46:35 zebul systemd-gpt-auto-generator[577]: Root partition not marked for growing the file system in the GPT partition table, not generating drop-in for systemd-growfs-root.service.
```

I don't think any of those logs are a problem, just noting them as "expected output" from the tool.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
