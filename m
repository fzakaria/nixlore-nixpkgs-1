From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate requires ffmpeg-full
Date: Fri, 27 Sep 2024 20:31:21 +0000
Message-ID: <344114.c2380007159@nixpkgs.nixlore.dev>
In-Reply-To: <344114@nixpkgs.nixlore.dev>
References: <344114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344114#issuecomment-2380007159
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CUDA is non‐free, so we can’t enable it by default. We could condition it on `config.cudaSupport` if it’s not already, with the side‐effect that users who enable CUDA will have to rebuild FFmpeg and the thousands of packages that depend on it; I’m not sure that trade‐off is worth it.

I agree that a module option is the best solution here.
