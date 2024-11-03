From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [teensy-loader-cli] add darwin build
Date: Sun, 03 Nov 2024 17:53:27 +0000
Message-ID: <353447.c2453510839@nixpkgs.nixlore.dev>
In-Reply-To: <353447@nixpkgs.nixlore.dev>
References: <353447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353447#issuecomment-2453510839
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of completeness, I should mention that there is an alternate approach of compiling with libusb on OSX:

https://github.com/PaulStoffregen/teensy_loader_cli/blob/03fca4156c244c7ad36bd368cf6e24531dbd566a/Makefile#L1-L9

That approach did not work for me. It compiled successfully but when I plugged in my Teensy to flash it, I got the error `Device is in use by "dummy" driver` and it hung indefinitely. I'm guessing that `libusb-compat-0_1` is just a stub on `aarch64-darwin`. I didn't fully go down the rabbithole to confirm this, since it seems preferable to use IOKit anyway.
