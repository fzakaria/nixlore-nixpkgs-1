From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Tue, 06 Feb 2024 08:01:38 +0000
Message-ID: <284135.c1928967727@nixpkgs.nixlore.dev>
In-Reply-To: <284135@nixpkgs.nixlore.dev>
References: <284135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284135#issuecomment-1928967727
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that the reason you've done it this way is because there's no way to specify the default in `loader.conf` such that a known-bad default won't be booted automatically. But I consider that a deficiency in systemd-boot (https://github.com/systemd/systemd/issues/31215) that should be fixed, rather than worked around.

Thank you for opening the issue upstream, I think you are right calling this a deficiency on systemd-boot's side, will follow this carefully.  
> 
> On that note, I greatly dislike how specialisations of a known-bad generation are the first fallback tried. Using `sort-key` to group by specialisation would avoid this. i.e. The boot order would look like `Gen 2; Gen 1; Gen 2 Spec A; Gen 1 Spec A`.

I have considered this option, and have several issues with it:

- Firstly, you are making the assumption that specialisations and "mother" generation are close enough that if the mother generation is bad, the specialisations probably are too.  I don't think that it is true. I could do a NixOS configuration with specialisation just changing the kernel version for example, and in that case I'd happy that my different kernel versions are tried before going to another generation.

- Secondly, we could sort the specialisation after the normal generations, but we cannot have it both ways: the order of tries is the same as the boot menu. I think specialisations users want them sorted after the mother generations in the boot menue to be able to select them easily. 
These are the reasons that motivated my choice to leave the ordering of specialisations as is.
