From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 18:47:07 +0000
Message-ID: <284874.c1917677833@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1917677833
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still an issue with SMM when secureboot is enabled.
For some reason enabling SMM still makes it impossible to update EFI variables. The qemu 8.2.1 bump doesn't fix that.


I don't know if we should build OVMF with a builtin set of keys. I'd much rather go with an approach like: https://github.com/baloo/nixpkgs/commit/0174b95f1ca993a45bab5ab9d92635f5d90c475d

Get the test driver (or whatever wrapper) to write the efivars storage directly, and embed a set of keys from the user if needed.
