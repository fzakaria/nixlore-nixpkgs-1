From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_oc: add driver runpath hook
Date: Thu, 06 Feb 2025 17:16:30 +0000
Message-ID: <377684.c2640513005@nixpkgs.nixlore.dev>
In-Reply-To: <377684@nixpkgs.nixlore.dev>
References: <377684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377684#issuecomment-2640513005
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay on my part.

What @Kiskae said is correct, adding the `autoAddDriverRunpath` hook properly patches the ELF and adds `/run/opengl-driver/lib` to the `RUNPATH`.

So I've dropped the patch as the hook is a more favorable method.

And unfortunately @genga898, I also don't have an NVIDIA graphics card. I've submitted the PR just because I made the patch for a friend who encountered the issue.

@Pablo1107, would it possible for you to test it again? Using a stub library I can see the `nvidia_oc` properly found the library, but I would like someone with an actual NVIDIA graphics card to test it before merge.
