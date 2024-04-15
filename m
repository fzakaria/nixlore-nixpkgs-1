From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luksroot: Use keyctl over ramfs
Date: Mon, 15 Apr 2024 17:06:38 +0000
Message-ID: <273591.c2057414274@nixpkgs.nixlore.dev>
In-Reply-To: <273591@nixpkgs.nixlore.dev>
References: <273591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273591#issuecomment-2057414274
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stackcoder None of that has anything to do with this issue. But I'll reply briefly and direct you to better places to go for support.

1. It's not possible for it to "lack mkMerge". That's part of the module system, not part of any individual options. I have no idea what you're talking about with this one. If you can demonstrate what you mean, please open another issue or ask on matrix what's going wrong, because your description is not possible.
2. The disk timeout problem [already has an issue](https://github.com/NixOS/nixpkgs/issues/250003) and it has been described at length. I agree it's not ideal, but we're still in search of a solution for this one that isn't just "no disk timeouts" or "everything is after `cryptsetup.target`", because obviously neither of those is ideal. There are workarounds you can implement for yourself; or actually, the *most correct* thing to do isn't even a workaround: Use `device = "/dev/mapper/foo";` for your LUKS file systems instead of `device = "/dev/disk/by-uuid/asdfasdf";`.
