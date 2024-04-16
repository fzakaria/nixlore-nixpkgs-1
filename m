From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parole: "The stream is taking too much time to load"
Date: Tue, 16 Apr 2024 12:44:56 +0000
Message-ID: <304308.c2059006291@nixpkgs.nixlore.dev>
In-Reply-To: <304308@nixpkgs.nixlore.dev>
References: <304308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304308#issuecomment-2059006291
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I will do the bisect then (I guess I have to build VMs to properly test this?).



- cfd86f964797 bad
- e92b60158819 good
- 73de017ef2d1 bad
- a4d4fe8c5002 bad
- d934204a0f8d bad
- faf912b08657 good
- f8e2ebd66d09 good
- d035354673e9a7e6d7e64d2d3b96e076ae98551d good
- 7d2eb73e4308bb292d5cab147f2fa45f646a5cb0 bad



Oh no https://github.com/NixOS/nixpkgs/compare/d035354673e9a7e6d7e64d2d3b96e076ae98551d...7d2eb73e4308bb292d5cab147f2fa45f646a5cb0 contains a staging merge... (I guess I would manually pick commits for testing)

- 6a27b0be7424eb193560fe10638cfe08823fd789 good `/nix/store/4bjvphhj456wc1lwf9b9zpfbk3ynhg34-nixos-vm`
- 6a27b0be7424eb193560fe10638cfe08823fd789 (+ cherry-picked 0648d5b544db929000cf19501d121e690c066792, db05de2c35d51d480ed1b87e8ee7db31018bda37, a32aa987d2b04f3d7eb432ed8d11062ccc5bdc88, cee13123c01af4538ee85a683f52794b8e0b5bd6, bc58c5634c3425367116795e9eae913ea5656b6a) bad
- 6a27b0be7424eb193560fe10638cfe08823fd789 (+ cherry-picked cee13123c01af4538ee85a683f52794b8e0b5bd6, bc58c5634c3425367116795e9eae913ea5656b6a) bad `/nix/store/kzm9b0lp77zarddvqh9qbq7ymcn9fj9a-nixos-vm/bin/run-nixos-vm`

If I am bisecting this correctly, it looks like the xdg-utils bump breaks this. @K900 any ideas? (parole is also broken for me on a Plasma 6 X11 session so testing there should be fine)
