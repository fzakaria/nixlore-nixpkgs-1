From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.40.1->0.41.1
Date: Mon, 31 Mar 2025 09:21:04 +0000
Message-ID: <394677.c2765653293@nixpkgs.nixlore.dev>
In-Reply-To: <394677@nixpkgs.nixlore.dev>
References: <394677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394677#issuecomment-2765653293
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor at least one of the errors is caused by 
```c
    if (!confstr(_CS_DARWIN_USER_CACHE_DIR, buf, sizeof(buf) - 1)) return PyErr_SetFromErrno(PyExc_OSError);
```
reading `_CS_DARWIN_USER_CACHE_DIR` fails, which looks like a permission issue, could it be a sand-boxing problem in macos? I will like to see any other `nixpkgs review` in darwin out of `gha` to be sure because I don't see any changes related to this in kitty. I don't own an mac device to test myself.
