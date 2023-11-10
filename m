From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 16:20:57 +0000
Message-ID: <263048.c1806032765@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1806032765
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand why that guard is there now.
It's from when ``openai-triton`` was only in torch if it was rocm or cuda.
Basically it's saying if we're not cuda, don't allow aarch64 since we're rocm.
That isn't the case anymore. I'm not even entirely sure we can't build amdgpu with aarch64 on this version of LLVM anyway.
