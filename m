From: "HVinther" <HVinther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Wed, 25 Sep 2024 06:58:21 +0000
Message-ID: <344213.c2373195094@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2373195094
X-GitHub-Login: HVinther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when running `nix-shell --pure -p R rPackages.callr rPackages.RCDT`, I can indeed load RCDT an run the first example in the vignette except for plotting. The only errors there seemed related to establishing a connecting with x11.
```
> library(RCDT)
Warning messages:
1: In rgl.init(initValue, onlyNULL) : RGL: unable to open X11 display
2: 'rgl.init' failed, running with 'rgl.useNULL = TRUE'. 

```
and 
```
plotDelaunay(
  del, type = "n", asp = 1, fillcolor = "distinct", lwd_borders = 3,
  xlab = NA, ylab = NA, axes = FALSE
)
Authorization required, but no authorization protocol specified

Error in .External2(C_X11, d$display, d$width, d$height, d$pointsize,  : 
  unable to start device X11cairo
In addition: Warning message:
In (function (display = "", width, height, pointsize, gamma, bg,  :
  unable to open connection to X11 display '
```
When calling session info in the pure shell I get the following:
```
> sessionInfo() 
R version 4.4.1 (2024-06-14)
Platform: x86_64-pc-linux-gnu
Running under: openSUSE Tumbleweed

Matrix products: default
BLAS/LAPACK: /nix/store/jdbpn0j9xj7rqgyq9q3274x3ampykw33-blas-3/lib/libblas.so.3;  LAPACK version 3.12.0

locale:
[1] C

time zone: Europe/Copenhagen
tzcode source: system (glibc)

attached base packages:
[1] stats     graphics  grDevices utils     datasets  methods   base     

loaded via a namespace (and not attached):
[1] compiler_4.4.1

```
Which seems the same as calling it in the impure shell, there I however get some warnings during startup of the R-session, which should also be visible in the screenshots
```
During startup - Warning messages:
1: Setting LC_CTYPE failed, using "C" 
2: Setting LC_COLLATE failed, using "C" 
3: Setting LC_TIME failed, using "C" 
4: Setting LC_MESSAGES failed, using "C" 
5: Setting LC_MONETARY failed, using "C" 
6: Setting LC_PAPER failed, using "C" 
7: Setting LC_MEASUREMENT failed, using "C" 
> sessionInfo() 
R version 4.4.1 (2024-06-14)
Platform: x86_64-pc-linux-gnu
Running under: openSUSE Tumbleweed

Matrix products: default
BLAS/LAPACK: /nix/store/jdbpn0j9xj7rqgyq9q3274x3ampykw33-blas-3/lib/libblas.so.3;  LAPACK version 3.12.0

locale:
[1] C

time zone: Europe/Copenhagen
tzcode source: system (glibc)

attached base packages:
[1] stats     graphics  grDevices utils     datasets  methods   base     

loaded via a namespace (and not attached):
[1] compiler_4.4.1
```
