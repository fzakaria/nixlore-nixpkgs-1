From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: fix dependencies on Darwin/Clang16
Date: Mon, 25 Mar 2024 18:30:15 +0000
Message-ID: <298957.c2018647513@nixpkgs.nixlore.dev>
In-Reply-To: <298957@nixpkgs.nixlore.dev>
References: <298957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298957#issuecomment-2018647513
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-darwin, ofBorg reports the error below while building sympow. The error looks like it comes from PARI.
```
  ***   Warning: new stack size = 268435456 (256.000 Mbytes).
  ***   at top-level: ...,-(-1)^l/(l-1)!*polcoeff(F(k),-l,X)*L^(l-1))*X
  ***                                             ^---------------------
  ***   in function F: if(k%2==0,J(k-2,X)/1!*J(k/2-1,X/2)*sinv(k,X),s
  ***                            ^------------------------------------
  ***   not a function in function call
  ***   at top-level: K=40;Ds=vector(K);Ds[1]=DERIV(P);for(i=2,K,Ds[
  ***                                         ^----------------------
  ***   not a function in function call
  ***   at top-level: ...0;while(log(10^(-70)+abs(ev(P,MM,N)))>-148,MM*
  ***                                             ^---------------------
  ***   not a function in function call
  ***   at top-level: ...TAFILE,STR,",",precision(IEEE(MM),18))
  ***                                             ^-------------
  ***   in function IEEE: ...h(x)<2,return(0));y=ceil(log(abs(x))/log(2));i
  ***                                                 ^---------------------
  *** log: domain error in log: series valuation != 0
  ***   at top-level: ...0;while(log(10^(-70)+abs(ch(2^l,20)))<-148,l+=
  ***                                             ^---------------------
  ***   in function ch: ev(P,x,C)-ev(P,x,C+20)
  ***                   ^----------------------
  ***   not a function in function call
  ***   at top-level: while(2^l<MM,while(log(10^(-70)+abs(ch(2*2^l,n
  ***                          ^-------------------------------------
  *** _<_: forbidden comparison t_SER , t_POL.
  ***   at top-level: coeffs(0)
  ***                 ^---------
  ***   in function coeffs: ...or(i=0,19,print("PS ",i);QD(polcoeff(polcoeff(
  ***                                                   ^---------------------
  ***   in function QD: local(A);A=[IEEE(x),0,0,0];A[2]=IEEE(x-A[1]);A
  ***                               ^----------------------------------
  ***   in function IEEE: ...h(x)<2,return(0));y=ceil(log(abs(x))/log(2));i
  ***                                                 ^---------------------
  *** log: domain error in log: series valuation != 0
  ***   Warning: new stack size = 268435456 (256.000 Mbytes).
  ***   at top-level: ...,-(-1)^l/(l-1)!*polcoeff(F(k),-l,X)*L^(l-1))*X
  ***                                             ^---------------------
  ***   in function F: .../2)*sinv(k,X),sqrt(Pi)/2*J(k-1,X)/1!*J(k-1,X)/
  ***                                              ^---------------------
  ***   not a function in function call
  ***   at top-level: K=40;Ds=vector(K);Ds[1]=DERIV(P);for(i=2,K,Ds[
  ***                                         ^----------------------
  ***   not a function in function call
  ***   at top-level: ...0;while(log(10^(-70)+abs(ev(P,MM,N)))>-148,MM*
  ***                                             ^---------------------
  ***   not a function in function call
  ***   at top-level: ...TAFILE,STR,",",precision(IEEE(MM),18))
  ***                                             ^-------------
  ***   in function IEEE: ...h(x)<2,return(0));y=ceil(log(abs(x))/log(2));i
  ***                                                 ^---------------------
  *** log: domain error in log: series valuation != 0
  ***   at top-level: ...0;while(log(10^(-70)+abs(ch(2^l,20)))<-148,l+=
  ***                                             ^---------------------
  ***   in function ch: ev(P,x,C)-ev(P,x,C+20)
  ***                   ^----------------------
  ***   not a function in function call
  ***   at top-level: while(2^l<MM,while(log(10^(-70)+abs(ch(2*2^l,n
  ***                          ^-------------------------------------
  *** _<_: forbidden comparison t_SER , t_POL.
  ***   at top-level: coeffs(0)
  ***                 ^---------
  ***   in function coeffs: ...or(i=0,19,print("PS ",i);QD(polcoeff(polcoeff(
  ***                                                   ^---------------------
  ***   in function QD: local(A);A=[IEEE(x),0,0,0];A[2]=IEEE(x-A[1]);A
  ***                               ^----------------------------------
  ***   in function IEEE: ...h(x)<2,return(0));y=ceil(log(abs(x))/log(2));i
  ***                                                 ^---------------------
  *** log: domain error in log: series valuation != 0
**ERROR** P02L not found in param_data file in second round
```
