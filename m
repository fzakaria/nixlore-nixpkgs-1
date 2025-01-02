From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add openssl as explicit buildInput
Date: Thu, 02 Jan 2025 20:27:11 +0000
Message-ID: <370076.c2568336972@nixpkgs.nixlore.dev>
In-Reply-To: <370076@nixpkgs.nixlore.dev>
References: <370076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370076#issuecomment-2568336972
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, something like:

```nix
assert withHomed -> withOpenssl;
assert withFido2 -> withOpenssl;
assert withSysupdate -> withOpenssl;
assert withImportd -> (wantGcrypt || withOpenssl);
assert withOpenssl -> !wantGcrypt;
```
Or something like that.
