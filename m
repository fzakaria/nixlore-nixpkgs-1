From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's udevadm fails in extra-utils
Date: Mon, 05 Aug 2024 13:52:32 +0000
Message-ID: <331907.c2269134759@nixpkgs.nixlore.dev>
In-Reply-To: <331907@nixpkgs.nixlore.dev>
References: <331907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331907#issuecomment-2269134759
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config: https://github.com/RossComputerGuy/nixpkgs-llvm-ws/blob/master/nixos/default.nix

During stage 1 init, several segfaults occur. Adding the trace option, the udevadm command appears to segfault repeatedly. Running udevadm on the host from the extra init derivation also crashes but the udevadm command in systemd appears to work. I think this is happening because strip ran on the binary twice. This issue only occurs with an LLVM built NixOS system.
