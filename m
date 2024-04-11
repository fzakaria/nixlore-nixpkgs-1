From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Thu, 11 Apr 2024 13:07:04 +0000
Message-ID: <302300.c2049655448@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-2049655448
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I misremembered something: I somehow had in mind that high compression levels also affect decompression performance in zstd which is why I stopped after `-15`. However, `-19 --long` may slow down the build-time significantly (though I don't care much about that), but its decompression speed is still way faster (with a naïve timing measurement from `pkgs.time` at least I got 0.02s wallclock time for zstd vs. 0.27s for xz for a 13M blob with 125% (zstd) CPU vs 99% CPU (xz)). I can live with these stats.

The total difference between xz and zstd compressed firmware is now 440M vs 460M, i.e. a size increase of 4.5% (vs 11% before).
