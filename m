From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: judy (timestamps in manpages)
Date: Sat, 29 Mar 2025 18:34:19 +0000
Message-ID: <393660.c2764017379@nixpkgs.nixlore.dev>
In-Reply-To: <393660@nixpkgs.nixlore.dev>
References: <393660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393660#issuecomment-2764017379
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @raboof here is my exploration on this issue and possible solution:
 
diffoscope output:
```diff
-.\" Auto-translated to nroff -man from ext/JudySL_funcs_3.htm by ../tool/jhton at Thu Mar 13 18:30:04 2025
+.\" Auto-translated to nroff -man from ext/JudySL_funcs_3.htm by ../tool/jhton at Sat Mar 29 16:50:18 2025
```
source:
```sh
# tool/jhton.c
(void) time(&currtime);
(void) printf(".\\\" Auto-translated to nroff -man from %s by %s at %s",
	      Filename, gc_myname, ctime(&currtime));
```
possible solution:
add a patch for jhton.c that uses `SOURCE_DATE_EPOCH` from env instead of the current timestamp, then inject a fixed timestamp into this variable in the preConfigure phase. 

Please let me know if I'm moving in the right direction
