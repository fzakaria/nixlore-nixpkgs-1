From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-arch: Failed to 'dlopen' libhsa-runtime64.so
Date: Mon, 25 Aug 2025 01:20:03 +0000
Message-ID: <263952.c3218549334@nixpkgs.nixlore.dev>
In-Reply-To: <263952@nixpkgs.nixlore.dev>
References: <263952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263952#issuecomment-3218549334
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could fix this by patching it to dlopen `hipconfig --path`/lib/libamdhip64.so.

hipamd still lives in clr so picking it up at runtime seems like the easiest way to break the circular dep.
