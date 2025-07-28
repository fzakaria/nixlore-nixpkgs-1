From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Mon, 28 Jul 2025 07:16:04 +0000
Message-ID: <412324.c3125861799@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3125861799
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre I can confirm that if I clone the master version of distrobox , install it with its provided "./install" script and recreate my current distroboxes with it, "--additional-flags "--device nvidia.com/gpu=all -e LD_LIBRARY_PATH=lib64:/lib"" works without issues.

Edit: I am now running into an issue after system reboot where distrobox master refuses to start a container:

'su: symbol lookup error: /nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6: undefined symbol: __tunable_is_initialized, version GLIBC_PRIVATE'

Further edit: It seems a lengthy workaround to the above issue is to recreate the distrobox every time this happens, which may mean the distrobox may not survive a reboot or system update(?) for me, even as it functions when running on the master version of distrobox, I think it may be rocky linux glibc being outdated as mentioned by @ereslibre
