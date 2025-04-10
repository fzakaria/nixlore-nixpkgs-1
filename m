From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Thu, 10 Apr 2025 08:44:41 +0000
Message-ID: <345652.c2792014689@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-2792014689
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xabufr The mini PC that I'm using to run Omada is compiling MongoDB since more than 2 hours now and still not done. This can't be a solution either... Btw. the CPU is a Intel Alder Lake-N N95, so the specs of our CPU's are pretty similar even though yours is 3 years older...

Edit: Okay, it's indeed a CPU issue - your both CPU's are too old. MongoDB requires AVX support since version 5.x+. You can check whether your CPU supports it with `grep avx /proc/cpuinfo` and then see whether you get any output. The `mongodb-7_0` packages contains patches to support CPU's without AVX, but at the costs of compiling the package yourself.
