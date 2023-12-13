From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Psmisc fall back to stat, when statx is missing
Date: Wed, 13 Dec 2023 06:41:54 +0000
Message-ID: <273747.c1853350981@nixpkgs.nixlore.dev>
In-Reply-To: <273747@nixpkgs.nixlore.dev>
References: <273747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273747#issuecomment-1853350981
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still some changes are needed, but I should probably upstream them, otherwise this is probably no-go, it's funny that strace only sees ENOSYS, so I guess glibc is silly
```
          postPatch = ''
            sed -i 's/else if (errno==ENOSYS)/else if (errno==ENOSYS || errno==EINVAL)/' src/statx.c
          '';
```
