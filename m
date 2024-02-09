From: "micha4w" <micha4w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Fri, 09 Feb 2024 16:40:35 +0000
Message-ID: <286672.c1936245936@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-1936245936
X-GitHub-Login: micha4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would also love this, but it might be confusing when you do a `nixos-rebuild switch` and then restart it might pick the old option instead of the newly created one.

You might be able to do `bootctl set-oneshot nixox-...`, but if you reboot twice, it could go back to the old option again (Not sure about that one though).
The option that is sure to work would be to change the EFI variable `4a67b082-0a4c-41cf-b6c7-440b29bb8c4f-LoaderEntryLastBooted` to the newly created entry.
