From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasco: init at 20040505_1
Date: Sun, 18 Feb 2024 11:30:11 +0000
Message-ID: <289580.c1951195780@nixpkgs.nixlore.dev>
In-Reply-To: <289580@nixpkgs.nixlore.dev>
References: <289580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289580#issuecomment-1951195780
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @a-n-n-a-l-e-e I used here `"CC=cc"` but still get the error on Darwin:
> 
> ```
> gcc: command not found
> ```

so the makefile doesn't use the usuall `CC` variable so we can't override it via the command line here.


```make
all: install

install:  pasco.c
        gcc -o pasco pasco.c -lm -lc;cp pasco ../bin

installwin:  pasco.c
        gcc -DCYGWIN -o pasco.exe pasco.c -lm -lc;cp pasco.exe ../bin

clean: 
        rm -f pasco.exe pasco
```
