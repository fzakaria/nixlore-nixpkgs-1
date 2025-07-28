From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Mon, 28 Jul 2025 19:50:58 +0000
Message-ID: <330017.c3129149635@nixpkgs.nixlore.dev>
In-Reply-To: <330017@nixpkgs.nixlore.dev>
References: <330017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330017#issuecomment-3129149635
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not against putting work on this again, but last time it was reverted it was because the seperator in the entry name that we used to separate name/boot counting metadata was also used in some specializations names. 

Now there are several ways to go:

1) Use another separator, that will breaks less things in the wild

2) Find another way to proceed to separate name and boot counting metadata.

In the discussions that I've had on this matter it was not clear that 1) was acceptable. I have not yet found any other satisfactory design. 
I am willing to do implementation work, but history has proved that we needed to converge on a proper design first, our systemd-boot backend is tricky and not well planned changes can break people's setup.
