From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox no WebGL and no audio (both firefox-esr and firefox)
Date: Wed, 06 Dec 2023 12:01:53 +0000
Message-ID: <272269.c1842734473@nixpkgs.nixlore.dev>
In-Reply-To: <272269@nixpkgs.nixlore.dev>
References: <272269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272269#issuecomment-1842734473
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's basically no way to do this without issues. If we include our own graphics drivers, as nixGL currently does, it'll break on systems where the OS uses a different driver version (notably Nvidia). If we use the underlying OS' copy of the graphics drivers, that will cause weird linking errors and dependency mismatches. There's unfortunately no good solution here if you don't control the entire system.
