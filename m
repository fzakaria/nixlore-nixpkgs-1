From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptsetup fails to open partition with TPM
Date: Mon, 17 Jun 2024 00:17:19 +0000
Message-ID: <282526.c2171955459@nixpkgs.nixlore.dev>
In-Reply-To: <282526@nixpkgs.nixlore.dev>
References: <282526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282526#issuecomment-2171955459
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to 24.05 lately, and I get a similar message now:

`sudo cryptsetup open --token-only --debug --test-passphrase /dev/nvme0n1p3`:
```
[snip]
# Checking volume passphrase [keyslot -1] using token.
# Token 0 unusable for segment 0 with desired keyslot priority 2.
# Trying to load libcryptsetup-token-systemd-tpm2.so.
# libcryptsetup-token-systemd-tpm2.so: cannot open shared object file: No such file or directory
No usable token is available.
```

So it probably is really related to that, with the root issue being cryptsetup's plugins still not being loaded correctly
