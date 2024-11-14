From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rJava: set JAVA_HOME, fixes darwin
Date: Thu, 14 Nov 2024 20:20:46 +0000
Message-ID: <355931.c2477336029@nixpkgs.nixlore.dev>
In-Reply-To: <355931@nixpkgs.nixlore.dev>
References: <355931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355931#issuecomment-2477336029
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than that, it works on x86_64-linux.

It's a bit weird that it doesn't work on darwin despite the explicit `export JAVA_HOME`. Is that the traditional way to set enc vars on darwin? do the other packages that manupulate JAVA_HOME work on darwin?
```
[ins] r$> library(rJava)

[ins] r$> example(.jcompare)

.jcmprr$> ## Don't show: 
.jcmprr$> .jinit()

.jcmprr$> ## End(Don't show)
.jcmprr$> s <- .jnew("java/lang/String", "foo")

.jcmprr$> .jequals(s, "foo") # TRUE
[1] TRUE

.jcmprr$> .jequals(s, "foo", strict=TRUE) # FALSE - "foo" is not a Java object
[1] FALSE

.jcmprr$> t <- s

.jcmprr$> .jequals(s, t, strict=TRUE) # TRUE
[1] TRUE

.jcmprr$> s=="foo" # TRUE
[1] TRUE

.jcmprr$> ## Don't show: 
.jcmprr$>  
.jcmprr$> 	stopifnot( 
.jcmpr+ 		.jequals(s, "foo"), 
.jcmpr+ 		!.jequals(s, "foo", strict=TRUE), 
.jcmpr+ 		.jequals(s, t, strict=TRUE), 
.jcmpr+ 		s == "foo"
.jcmpr+ 	)

.jcmprr$> ## End(Don't show)
.jcmprr$> 
.jcmprr$> Double <- J("java.lang.Double")

.jcmprr$> d1 <- new( Double, 0.0 ) 

.jcmprr$> d2 <- new( Double, 1.0 )

.jcmprr$> d3 <- new( Double, 0.0 )

.jcmprr$> d1 < d2
[1] TRUE

.jcmprr$> d1 <= d3
[1] TRUE

.jcmprr$> d1 >= d3
[1] TRUE

.jcmprr$> d1 > d2
[1] FALSE

.jcmprr$> # cannot compare a Double and a String
.jcmprr$> try( d1 < "foo" )
Error in .jcall("RJavaComparator", "I", "compare", .jcast(a), .jcast(b)) : 
  NotComparableException: objects of class java.lang.Double and java.lang.String are not comparable

.jcmprr$> # but can compare a Double and an Integer
.jcmprr$> d1 < 10L
[1] TRUE

.jcmprr$> ## Don't show: 
.jcmprr$> 	stopifnot( 
.jcmpr+ 		d1 < d2       ,
.jcmpr+ 		d1 <= d3      ,
.jcmpr+ 		d1 >= d3      ,
.jcmpr+ 		! (d1 > d2 )  , 
.jcmpr+ 		inherits( try( d1 < "foo", silent = TRUE ), "try-error" ), 
.jcmpr+ 		d1 < 10L )

.jcmprr$> ## End(Don't show)
.jcmprr$> 
.jcmprr$> 
.jcmprr$> 
.jcmprr$> 
.jcmprr$> 

[ins] r$> Sys.getenv("JAVA_HOME")
[1] "/nix/store/3vhlpdyqkrwk9arf84iaxk935r71rxvx-openjdk-21.0.5+11"
```
