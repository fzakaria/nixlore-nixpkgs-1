From: "jurajbadal" <jurajbadal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: thunderbolt dock doesn't work on kernel 6.12.34
Date: Wed, 07 Jan 2026 18:07:54 +0000
Message-ID: <420730.c3720109888@nixpkgs.nixlore.dev>
In-Reply-To: <420730@nixpkgs.nixlore.dev>
References: <420730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420730#issuecomment-3720109888
X-GitHub-Login: jurajbadal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Kernel 6.12.57 - External NVMe Drive Issue & Solution

## The Problem

**Hardware:** ACASIS TBU405PM Thunderbolt NVMe enclosure (1TB)
**Symptom:** External drive doesn't mount automatically after boot on kernel 6.12.57
- LED shows RED instead of GREEN/BLUE
- `/mnt/linux_work/` appears empty
- Drive device (nvme3n1) may not appear in `lsblk` immediately

## The solution
Step 1: Reload Thunderbolt Module (Essential!)
```bash
sudo modprobe -r thunderbolt
sudo modprobe thunderbolt
```

**Wait 2-3 seconds** - The LED should turn GREEN/BLUE and the drive should appear in system monitor.

### Step 2: Mount the Drive
```bash
sudo mount -a
```

### Step 3: Verify it worked - but your path please haha
```bash
df -h /mnt/linux_work
ls /mnt/linux_work/
```
