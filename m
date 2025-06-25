From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add devicetree support
Date: Wed, 25 Jun 2025 23:05:44 +0000
Message-ID: <396334.c3006484695@nixpkgs.nixlore.dev>
In-Reply-To: <396334@nixpkgs.nixlore.dev>
References: <396334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396334#issuecomment-3006484695
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I would think that integrating a Snapdragon-specific device tree auto-detector into the upstream ISO build would be even less well received, what's your opinion on that?

Right. I think the answer, which is laid out in detail in the article linked in my previous comment, is that the right tool doesn't exist yet. The thing that's probably closest is systemd-stub's `.dtbauto`, but getting NixOS to use systemd-stub comes with its own set of problems. So unfortunately I think we just *can't* properly solve this problem right now. Which tempts me to reject this PR in premise, but more on that later (spoiler: we should probably just merge this PR).

> While we are discussing this, what would be your idea for setting the devicetree for the installed system?

I don't think any change to `nixos-generate-config` is necessary. Either we have a runtime DTB selection solution, in which case we can simply use that for the installed system, or we don't, in which case the user must already configure the DTB for their ISO manually (via this PR) and can do so for their target configuration as well. As for boot loader support, I think it's fine for NixOS to simply not support whatever solution we end up with for all boot loaders.

---

Note for the future: It is my intention to replace Grub in the ISO with systemd-boot before 25.11, and to use the existing `systemd-boot-builder.py` to build the ESP rather than creating it from scratch like `iso-image.nix` does now. As a result, when that's done, we will inadvertently support `hardware.deviceTree` for the ISO, similar to this PR, because `systemd-boot-builder.py` supports it. So I'm tempted to merge this anyway, despite my objections. A proper solution to the problem likely won't be available for the foreseeable future, and we're likely to (unintentionally) have a solution just like this one before 25.11 anyway.
