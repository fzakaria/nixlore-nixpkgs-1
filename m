From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ath{10,11,12}k-firmware: init
Date: Tue, 27 May 2025 04:57:49 +0000
Message-ID: <406698.c2911095951@nixpkgs.nixlore.dev>
In-Reply-To: <406698@nixpkgs.nixlore.dev>
References: <406698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406698#issuecomment-2911095951
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that these versions may, and do, diverge from what's already in linux-firmware, and may be required to use certain newer wifi devices).

I'm curious since I was poking around with ath firmware for myself recently, made a package like this for myself, and then afterware realized that in practice the `linux-firmware` package already had everything and I just had to wait a couple days for it to catch up.

Can you say more about the differences you see or devices that require this? 

When I diff `linux-firmware` and the `ath{10,11,12}k-firmware` packages this PR adds, it looks largely identical, and in fact the `linux-firmware` package has more total firmwares (mostly from having older versions retained).

The diff I see is this (ignoring the `notice.txt` files):

```
 lib/firmware/ath10k/QCA6174/hw3.0/board.bin                     | Bin 8124 -> 0 bytes
 lib/firmware/ath10k/QCA6174/hw3.0/firmware-4.bin                | Bin 733784 -> 0 bytes
 lib/firmware/ath10k/QCA6174/hw3.0/firmware-sdio-6.bin           | Bin 607252 -> 0 bytes
 lib/firmware/ath10k/QCA9377/hw1.0/firmware-5.bin                | Bin 783336 -> 0 bytes
 lib/firmware/ath10k/QCA9377/hw1.0/firmware-sdio-5.bin           | Bin 617852 -> 0 bytes
 lib/firmware/ath10k/QCA988X/hw2.0/firmware-4.bin                | Bin 241892 -> 0 bytes
 lib/firmware/ath10k/WCN3990/hw1.0/firmware-5.bin                | Bin 60 -> 0 bytes
 lib/firmware/ath10k/WCN3990/hw1.0/qcm2290/firmware-5.bin        | Bin 60 -> 0 bytes
 lib/firmware/ath10k/WCN3990/hw1.0/qcm2290/wlanmdsp.mbn          | Bin 3828228 -> 0 bytes
 lib/firmware/ath10k/WCN3990/hw1.0/qrb4210/firmware-5.bin        | Bin 60 -> 0 bytes
 lib/firmware/ath10k/WCN3990/hw1.0/qrb4210/wlanmdsp.mbn          | Bin 3828228 -> 0 bytes
 lib/firmware/ath10k/WCN3990/hw1.0/wlanmdsp.mbn                  | Bin 3725044 -> 0 bytes
 lib/firmware/ath11k/QCA6698AQ/hw2.1/amss.bin                    | Bin 5140480 -> 5005312 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/qcm6490/wpss.mbn              | Bin 7734064 -> 0 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b00                      | Bin 0 -> 340 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b01                      | Bin 0 -> 6848 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b02                      | Bin 0 -> 10300 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b03                      | Bin 0 -> 4096 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/{sc7280/wpss.mbn => wpss.b04} | Bin 7463728 -> 5819999 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b05                      | Bin 0 -> 164332 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b06                      | Bin 0 -> 266684 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b07                      | Bin 0 -> 1176368 bytes
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.b08                      |   0
 lib/firmware/ath11k/WCN6750/hw1.0/wpss.mdt                      | Bin 7463728 -> 7188 bytes
 lib/firmware/ath11k/WCN6855/hw2.0/regdb.bin                     | Bin 24310 -> 0 bytes
 lib/firmware/ath11k/WCN6855/hw2.1/amss.bin                      | Bin 4988928 -> 0 bytes
 lib/firmware/ath11k/WCN6855/hw2.1/board-2.bin                   | Bin 6429240 -> 0 bytes
 lib/firmware/ath11k/WCN6855/hw2.1/m3.bin                        | Bin 266684 -> 0 bytes
 lib/firmware/ath11k/WCN6855/hw2.1/regdb.bin                     | Bin 24310 -> 0 bytes
 29 files changed
```

Which is to say:

1. ath12k is identical
2. linux-firmware has 18 files that the ath* packages don't (like `ath10k/QCA6174/hw3.0/firmware-4.bin` etc)
3. There are differences around the `wpss.*` files due to [linux choosing to squash them](https://lists.infradead.org/pipermail/ath11k/2024-October/006417.html), but I believe the supported hardware there should be identical.
4. `ath11k/QCA6698AQ/hw2.1/amss.bin` is different by a few hundred KBs.

So I guess, in summary, when I diff the output files from these new packages with `linux-firmware`, the only difference I see that seems meaningful is the single `lib/firmware/ath11k/QCA6698AQ/hw2.1/amss.bin` file

Am I missing something in how I'm diffing these packages?

Is the intent of this package to be able to consume firmware updates quicker than `linux-firmware` pulls them (though in practice, it seems to pull them quite quickly, usually within a week)?
