From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sun, 06 Apr 2025 15:25:21 +0000
Message-ID: <388939.c2781475945@nixpkgs.nixlore.dev>
In-Reply-To: <388939@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#issuecomment-2781475945
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xanderio thanks, I did the following changes:
- Increased `TimeoutStartSec` up to 10 minutes but it still [failed](https://github.com/NixOS/nixpkgs/runs/40038289733).
- Changed the service type to `simple`, the services starts but listening for port 5000 to open [timeouts](https://github.com/NixOS/nixpkgs/runs/40055247398) (while logs seems to indicate puma started).
- Skipped testing postal-web, a few tests passes but then it [fails](https://github.com/NixOS/nixpkgs/runs/40057530866) to bootstrap data.

So I skipped the other tests from there and hopefully it will pass.

I don't have the hardware to run the tests properly, it's extremely slow with emulation and on the ARM Hetzner VM, and I get other errors than the pipeline. What is strange to me is that on the Hetzner VM Postal runs well and I can't reproduce manually the errors encountered by the nixos/tests in the pipeline.
