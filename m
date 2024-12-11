From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use pbkdf2 in luksFormat example in manual
Date: Wed, 11 Dec 2024 11:08:20 +0000
Message-ID: <324753.c2535547291@nixpkgs.nixlore.dev>
In-Reply-To: <324753@nixpkgs.nixlore.dev>
References: <324753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324753#issuecomment-2535547291
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sjamaan The only thing the manual says about a setup like that is this:
> 
> > Should grub be used as bootloader, and /boot is located on an encrypted partition, it is necessary to add the following grub option:
> 
> ```
> {
>   boot.loader.grub.enableCryptodisk = true;
> }
> ```
> 
> Note that the manual never instructs you to encrypt `/boot`. Because it's not a recommended setup.

It doesn't instruct you to, but it implies that it's a supported setup. As such, I think it's prudent to at least *mention* that grub can't currently deal with Argon2.

*edit* remember that I wasn't the only one running into this, see the discourse thread linked in my OP. That's at least two more people who ran into this (who bothered to report it)
