From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra on darwin
Date: Sun, 21 Apr 2024 18:04:30 +0000
Message-ID: <305013.c2068150926@nixpkgs.nixlore.dev>
In-Reply-To: <305013@nixpkgs.nixlore.dev>
References: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013#issuecomment-2068150926
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Noticed the same issues with `sf` and `vapour`. Here is what I did to get it to build on Github Actions:
> 
> ```
>  terra = pkgs.rPackages.terra.overrideAttrs (attrs: {
>    configureFlags = [
>         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
>       ];
>  });
>  sf = pkgs.rPackages.sf.overrideAttrs (attrs: {
>    configureFlags = [
>         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
>       ];
>  });
>  vapour = pkgs.rPackages.vapour.overrideAttrs (attrs: {
>    configureFlags = [
>         "--with-proj-lib=${pkgs.lib.getLib pkgs.proj}/lib"
>       ];
>  });
> ```
> 
> Again, if someone with darwin hardware can try, that'd be great 😄
> 
> These flags are not needed on linux though, and I don't know how to apply these flags on darwin only. They don't prevent building on linux though.

```sh
> .libPaths(.libPaths()[-1])
> .libPaths()
 [1] "/nix/store/3wycd2immlxwkzky0vxcfaf36qq2gzmd-r-Rcpp-1.0.12/library"                        
 [2] "/nix/store/fjzgjswwzqlxkbyaiksw19zra5pl3a5a-r-sf-1.0-16/library"                          
 [3] "/nix/store/ijy5m5nx9vzbi1d3gg8vj39cknppzv7h-r-classInt-0.4-10/library"                    
 [4] "/nix/store/94zaagaw6rg9jqca6gz3bpzgzfgfxvih-r-class-7.3-22/library"                       
 [5] "/nix/store/4b18ha68y10wgpr87v82y62kpzhr43mz-r-MASS-7.3-60.0.1/library"                    
 [6] "/nix/store/7kax9rvm8plnlm61lf3w7gq3i7d8cw40-r-e1071-1.7-14/library"                       
 [7] "/nix/store/5lw0qlrg1mfkbklbxwvwclryjw9pj6pw-r-proxy-0.4-27/library"                       
 [8] "/nix/store/7la1ckzdzm3r1c2q087asawdj5952gpn-r-KernSmooth-2.23-22/library"                 
 [9] "/nix/store/0a415lrf6vn4h0vjyr2ipkg1y6yzlwqd-r-DBI-1.2.2/library"                          
[10] "/nix/store/nxnqc027342i8gviy5c98rvmpr3y685p-r-magrittr-2.0.3/library"                     
[11] "/nix/store/daana6ym4906fqpq5izjwk4967aiab3q-r-s2-1.1.6/library"                           
[12] "/nix/store/gxcl5c3dl01xnb3bj79bxdvg5zxglqbk-r-wk-0.9.1/library"                           
[13] "/nix/store/h202xdmrw9azwchyqf2b5gqd52x2zbdq-r-units-0.8-5/library"                        
[14] "/nix/store/1hc7g2wc00qazjwbxb2kbnw7jkpihfg2-r-vapour-0.9.5/library"                       
[15] "/nix/store/m5vfkb972bmjihv4gqfasi5z8nqjarnj-r-jsonlite-1.8.8/library"                     
[16] "/nix/store/1431dnq218bz3v9m6gk94fa4m8aa894i-r-nanoarrow-0.4.0.1/library"                  
[17] "/nix/store/5ylipgzwqx1xs6cadrv5wxrjsial7wlr-apple-framework-CoreFoundation-11.0.0/Library"
[18] "/nix/store/qyg9jzkvx6w3zwpd6hifzjm1871jfd7k-R-4.3.3/lib/R/library"                        
[19] "/nix/store/lqbn21h94fws9gbypxdcavim6jsnwlfd-r-terra-1.7-71/library"                       
> library(sf)
Linking to GEOS 3.12.1, GDAL 3.8.5, PROJ 9.4.0; sf_use_s2() is TRUE
> library(terra)
code for methods in class “Rcpp_SpatCategories” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatCategories” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatDataFrame” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatDataFrame” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatExtent” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatExtent” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatFactor” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatFactor” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatGraph” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatGraph” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatMessages” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatMessages” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatOptions” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatOptions” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatRaster” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatRaster” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatRasterCollection” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatRasterCollection” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatRasterStack” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatRasterStack” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatSRS” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatSRS” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatTime_v” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatTime_v” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatVector” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatVector” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatVectorCollection” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatVectorCollection” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatVectorProxy” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
code for methods in class “Rcpp_SpatVectorProxy” was not checked for suspicious field assignments (recommended package ‘codetools’ not available?)
terra 1.7.71
> library("vapour")
```
