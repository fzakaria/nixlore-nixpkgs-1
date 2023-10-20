From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.sh: line 5: mktemp: command not found
Date: Fri, 20 Oct 2023 13:21:44 +0000
Message-ID: <262266.c1772732128@nixpkgs.nixlore.dev>
In-Reply-To: <262266@nixpkgs.nixlore.dev>
References: <262266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262266#issuecomment-1772732128
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I do, I have:
```bash
  ESP_MIRROR=$(mktemp -d)
  cp -r /boot/efi/EFI $ESP_MIRROR
  for i in /boot/efis/*; do
  cp -r $ESP_MIRROR/EFI $i
  done
  rm -rf $ESP_MIRROR
```

I'll investigate why I put that there, I forgot...
Might be part of the zfs install howto I followed, not sure...

Still; it worked before, what would cause it to not work anymore?
