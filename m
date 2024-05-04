From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: siyuan
Date: Sat, 04 May 2024 22:30:32 +0000
Message-ID: <305131.c2094481324@nixpkgs.nixlore.dev>
In-Reply-To: <305131@nixpkgs.nixlore.dev>
References: <305131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305131#issuecomment-2094481324
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Relevant files:
> 
>     * https://github.com/88250/gulu/blob/master/file.go
> 
I took a peek at this. `filelock.CopyNewtimes` only stops calling `os.chtime` on the new files and still sets the source mode.
https://github.com/88250/gulu/blob/dfdea8ef020e51fd98cafd39b42ae46b14830ee5/file.go#L275
https://github.com/88250/gulu/blob/dfdea8ef020e51fd98cafd39b42ae46b14830ee5/file.go#L290

I think calling `os.chmod` on the files copied to the dest should be enough to fix it. right? 

Would you like to create a pull request for it? It's hard to keep track of things in the comments.
