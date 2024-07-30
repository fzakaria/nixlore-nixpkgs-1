From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny, cinny-desktop: 3.2.0 -> 4.0.3
Date: Tue, 30 Jul 2024 08:32:34 +0000
Message-ID: <329885.c2257782800@nixpkgs.nixlore.dev>
In-Reply-To: <329885@nixpkgs.nixlore.dev>
References: <329885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329885#issuecomment-2257782800
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you test the update on your machine?
> 
> I receive the following on `linux-x86_64`

Ah, I have the same issue now, when I tested this, it seemed to work. Console output:
```
Asset `home/olm.wasm` not found; fallback to home/olm.wasm.html
Asset `home/olm.wasm` not found; fallback to home/olm.wasm.html
```

I think I found the issue https://github.com/cinnyapp/cinny/blob/4c76a7fd180c56daacae3fc3c01706aa3ea92bd2/vite.config.js#L49
Cinny is not proxying properly to the olm.wasm it copies.
